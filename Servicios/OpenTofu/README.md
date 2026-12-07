<div align="center">

# 🏗️ OpenTofu & Ansible — Declarative Infrastructure as Code

**Aprovisionamiento automatizado de máquinas virtuales y contenedores LXC sobre Proxmox VE mediante OpenTofu, Cloud-Init, inventario dinámico y Ansible, orquestado desde Forgejo Actions.**

[![OpenTofu](https://img.shields.io/badge/OpenTofu-1.6+-FFDA18?style=for-the-badge&logo=opentofu&logoColor=black)](https://opentofu.org/)
[![Proxmox VE](https://img.shields.io/badge/Proxmox_VE-API_RBAC-E57000?style=for-the-badge&logo=proxmox&logoColor=white)](https://www.proxmox.com/)
[![Ansible](https://img.shields.io/badge/Ansible-Dynamic_Inventory-EE0000?style=for-the-badge&logo=ansible&logoColor=white)](https://www.ansible.com/)
[![Cloud-Init](https://img.shields.io/badge/Cloud--Init-Automated_Setup-0078D4?style=for-the-badge&logo=linux&logoColor=white)](https://cloudinit.readthedocs.io/)
[![Forgejo Actions](https://img.shields.io/badge/Forgejo_Actions-Self--Hosted_Runner-FB923C?style=for-the-badge&logo=forgejo&logoColor=white)](https://forgejo.org/)

</div>

---

## ⚙️ Arquitectura y Flujo CI/CD (Día 1 → Día 2)

Este módulo unifica el aprovisionamiento de infraestructura (**Día 1**) con la gestión de configuración y monitoreo (**Día 2**) en un único pipeline reproducible:

```mermaid
flowchart LR
    A[Git Push] --> B[Forgejo Repo]
    B -->|Trigger paths: OpenTofu/**| C[Forgejo Runner :host]
    C --> D[tofu init & apply]
    D -->|API Token RBAC| E[Proxmox VE]
    E --> F[VM / LXC + Cloud-Init]
    D -->|local_file| G[inventory.ini]
    G --> H[Ansible Playbooks]
    H -->|Hardening & SIEM| F
```

1. **Aprovisionamiento declarativo (`OpenTofu`):** El provider `bpg/proxmox` se autentica contra la API de Proxmox VE, clona una plantilla base Debian (`Cloud-Init`) y configura recursos de cómputo, almacenamiento e interfaz de red con IP estática e inyección de llaves SSH.
2. **Puente de inventario dinámico (`local_file`):** Al finalizar `tofu apply`, OpenTofu renderiza automáticamente un archivo `inventory.ini` con la dirección IP, hostname y usuario administrativo de los nodos creados.
3. **Configuración post-despliegue (`Ansible`):** El runner encadena la ejecución de Ansible contra ese inventario recién generado para validar conectividad SSH, aplicar hardening base y registrar el nodo en el stack de observabilidad y seguridad (**Wazuh SIEM**, **Prometheus Node Exporter** y **Promtail/Loki**).

---

## 🔐 Seguridad, RBAC e Higiene de Secretos

* **Principio de menor privilegio (Proxmox RBAC):** En lugar de utilizar `root@pam`, OpenTofu opera con un usuario dedicado (`tofu@pve`) y un rol personalizado (`TofuProv`) acotado exclusivamente a gestión de VMs/LXC, almacenamiento y red.
* **Aislamiento de credenciales y estado:** Los archivos `*.tfvars`, `*.tfstate` y el `inventory.ini` generado en tiempo de ejecución están excluidos mediante `.gitignore` y nunca se versionan en el repositorio.
* **Variables sensibles:** El token de API está declarado con `sensitive = true` en `variables.tf` para evitar su exposición en los logs de salida del runner.

---

## 📂 Estructura del Módulo

| Archivo | Descripción |
| :--- | :--- |
| `providers.tf` | Configuración de los providers `bpg/proxmox` (`~> 0.70`) y `hashicorp/local` (`~> 2.5`) con restricción de versión `>= 1.6.0`. |
| `variables.tf` | Definición tipada de parámetros de entrada (`proxmox_endpoint`, `proxmox_api_token`, `ssh_public_key`). |
| `terraform.tfvars.example` | Plantilla sanitizada de referencia para inicializar entornos locales o runners de CI/CD. |
| `main.tf` | Definición declarativa del recurso `proxmox_virtual_environment_vm`, hardware virtualizado, red `vmbr0` y bloque `initialization` de Cloud-Init. |
| `outputs.tf` | Exportación de `vm_id`, `vm_ipv4` y recurso `local_file` para generar `inventory.ini` dinámicamente. |

---

## 🚀 Ejecución Local

```bash
# 1. Crear archivo de variables a partir de la plantilla
cp terraform.tfvars.example terraform.tfvars

# 2. Inicializar providers y validar sintaxis
tofu init
tofu fmt -check
tofu validate

# 3. Previsualizar plan y aplicar infraestructura
tofu plan
tofu apply

# 4. Ejecutar playbooks de Ansible sobre el inventario generado
ansible-playbook -i inventory.ini ../Ansible/Playbooks/monitoring-siem-agents.yml
```

---

## 🗺️ Roadmap de Evolución

* [ ] **Modularización con `for_each`:** Abstraer los recursos de VMs y contenedores LXC en módulos reutilizables (`modules/proxmox-lxc` y `modules/proxmox-vm`) alimentados por mapas de configuración.
* [ ] **Remote State Backend:** Migrar `terraform.tfstate` desde el almacenamiento local del runner hacia un backend remoto con bloqueo de estado (*state locking*).
* [ ] **Separación de etapas CI:** Incorporar un paso previo de `tofu plan` en *Pull Requests* antes de ejecutar `tofu apply` en `main`.