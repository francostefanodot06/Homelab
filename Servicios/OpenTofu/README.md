# 🏗️ Infrastructure as Code (IaC) — OpenTofu + Ansible

![OpenTofu](https://img.shields.io/badge/OpenTofu-FFDA18?style=for-the-badge&logo=opentofu&logoColor=black)
![Proxmox VE](https://img.shields.io/badge/Proxmox_VE-E57000?style=for-the-badge&logo=proxmox&logoColor=white)
![Ansible](https://img.shields.io/badge/Ansible-EE0000?style=for-the-badge&logo=ansible&logoColor=white)
![Forgejo Actions](https://img.shields.io/badge/Forgejo_CI/CD-FB923C?style=for-the-badge&logo=forgejo&logoColor=white)
![Cloud-Init](https://img.shields.io/badge/Cloud--Init-0078D4?style=for-the-badge&logo=linux&logoColor=white)

Aprovisionamiento declarativo de infraestructura sobre **Proxmox VE** mediante **OpenTofu**, inicialización automatizada con **Cloud-Init** y configuración post-despliegue con **Ansible**, orquestado desde un pipeline CI/CD self-hosted en **Forgejo Actions**.

---

## 🔄 Arquitectura y Pipeline CI/CD (Día 1 + Día 2)

El flujo separa el aprovisionamiento de recursos virtuales (**Día 1**) de la configuración del sistema operativo y agentes de observabilidad/seguridad (**Día 2**), conectando ambas etapas mediante un inventario dinámico generado en tiempo de ejecución:

~~~mermaid
flowchart LR
    A[Git Push main] -->|Path Filter: OpenTofu/**| B[Forgejo Repo]
    B --> C[Forgejo Runner :host]
    C --> D[tofu init & apply]
    D -->|API Token RBAC| E[Proxmox VE Cluster]
    E --> F[VM / LXC + Cloud-Init]
    D -->|local_file| G[inventory.ini]
    G --> H[Ansible Playbooks]
    H -->|Hardening + Wazuh + Promtail| F
~~~

---

## 🔐 Seguridad y Privilegios Mínimos (RBAC)

Para evitar el uso de `root@pam` en automatizaciones, OpenTofu autentica contra la API de Proxmox mediante un usuario dedicado (`tofu@pve`) con un rol personalizado (`TofuProv`) acotado estrictamente a las operaciones de ciclo de vida necesarias:

| Categoría | Permisos Asignados | Propósito |
| :--- | :--- | :--- |
| **Ciclo de Vida VM/CT** | `VM.Allocate`, `VM.Clone`, `VM.PowerMgmt`, `VM.Audit` | Crear, clonar plantillas, encender y destruir nodos. |
| **Configuración Hardware** | `VM.Config.CPU`, `VM.Config.Memory`, `VM.Config.Disk`, `VM.Config.Network`, `VM.Config.Cloudinit`, `VM.Config.Options` | Ajustar recursos, interfaces de red e inyectar llaves SSH/IPs vía Cloud-Init. |
| **Almacenamiento** | `Datastore.AllocateSpace`, `Datastore.Audit` | Asignar discos virtuales sobre `local-lvm` y pools ZFS. |
| **Gestión de Secretos** | `terraform.tfvars` + `.gitignore` | Credenciales e IPs reales aisladas del control de versiones; plantilla pública en `terraform.tfvars.example`. |

---

## 📂 Estructura del Directorio

| Archivo | Descripción |
| :--- | :--- |
| `providers.tf` | Configuración de providers (`bpg/proxmox` y `hashicorp/local`) y restricción de versión mínima (`>= 1.6.0`). |
| `variables.tf` | Definición tipada de variables de entrada (`proxmox_endpoint`, `proxmox_api_token` marcado como `sensitive`, `ssh_public_key`). |
| `terraform.tfvars.example` | Plantilla sanitizada de referencia para despliegue local o en el directorio de estado del runner. |
| `main.tf` | Definición declarativa del recurso `proxmox_virtual_environment_vm`, clonación desde template base y parámetros Cloud-Init. |
| `outputs.tf` | Exportación de `vm_id` / `vm_ipv4` y generación automática de `inventory.ini` para Ansible. |

---

## 🚀 Ejecución Local

~~~bash
# 1. Copiar plantilla de variables y completar credenciales
cp terraform.tfvars.example terraform.tfvars

# 2. Inicializar providers y previsualizar cambios
tofu init
tofu plan

# 3. Aprovisionar infraestructura y generar inventory.ini
tofu apply

# 4. Ejecutar configuración Día 2 con Ansible
ansible-playbook -i inventory.ini ../Ansible/Playbooks/monitoring-siem-agents.yml
~~~

---

## 🗺️ Evolución Planificada

- [ ] **Modularización reutilizable:** Extraer la definición de nodos en `modules/proxmox-lxc` y `modules/proxmox-vm` iterando con `for_each` sobre un mapa de servicios.
- [ ] **Backend de estado remoto:** Migrar `terraform.tfstate` local hacia un backend con bloqueo concurrente (PostgreSQL o S3 compatible).
- [ ] **Validación en Pull Requests:** Añadir etapa previa de `tofu fmt -check`, `tofu validate` y `tofu plan` antes de aplicar cambios en `main`.
