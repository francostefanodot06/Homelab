<div align="center">

# 🏗 OpenTofu & Ansible — Declarative Infrastructure as Code

**Aprovisionamiento declarativo de contenedores LXC sobre Proxmox VE mediante OpenTofu (`for_each`), inventario dinámico, service discovery en Prometheus y Ansible, orquestado con GitOps desde Forgejo Actions.**

[![OpenTofu](https://img.shields.io/badge/OpenTofu-1.6+-FFDA18?style=for-the-badge&logo=opentofu&logoColor=black)](https://opentofu.org/)
[![Proxmox VE](https://img.shields.io/badge/Proxmox_VE-API_RBAC-E57000?style=for-the-badge&logo=proxmox&logoColor=white)](https://www.proxmox.com/)
[![Ansible](https://img.shields.io/badge/Ansible-Dynamic_Inventory-EE0000?style=for-the-badge&logo=ansible&logoColor=white)](https://www.ansible.com/)
[![Prometheus](https://img.shields.io/badge/Prometheus-File_SD-E6522C?style=for-the-badge&logo=prometheus&logoColor=white)](https://prometheus.io/)
[![Forgejo Actions](https://img.shields.io/badge/Forgejo_Actions-Self--Hosted_Runner-FB923C?style=for-the-badge&logo=forgejo&logoColor=white)](https://forgejo.org/)

</div>

---

## ⚙ Arquitectura y Flujo CI/CD (Día 1 → Día 2)

Este módulo unifica el aprovisionamiento declarativo de infraestructura (**Día 1**) con la gestión de configuración, SIEM y observabilidad (**Día 2**) en un único pipeline reproducible:

```mermaid
flowchart LR
    A[Git Push] --> B[Forgejo Repo]
    B -->|Trigger: OpenTofu / Ansible / Workflow| C[Forgejo Runner LXC]
    C --> D[tofu fmt / validate / apply]
    D -->|API Token RBAC| E[Proxmox VE Cluster]
    E --> F[LXC Debian 12 + DNS + SSH]
    D -->|local_file| G[ansible.cfg + inventory.ini]
    D -->|local_file + SCP| H[Prometheus file_sd_configs]
    G --> I[Ansible Playbooks]
    I -->|Wazuh / Node Exporter / Promtail| F
    I -->|Docker + Portainer Agent| F
```

1. **Aprovisionamiento declarativo con `for_each` (`OpenTofu`):** El provider `bpg/proxmox` se autentica contra la API de Proxmox VE e itera sobre el mapa `var.lxcs` para crear, actualizar in-place o destruir contenedores LXC (`purge_on_destroy = true`) con IP estática, servidores DNS explícitos e inyección de llaves SSH.
2. **Puente de inventario dinámico y Service Discovery (`local_file`):** Al finalizar `tofu apply`, OpenTofu genera automáticamente `ansible.cfg`, `inventory.ini` (segmentado en `[tofu_lxcs]`, `[monitored_hosts]` y `[docker_nodes]`) y `prometheus_targets.json`, que el runner sincroniza vía `SCP` hacia el nodo de monitoreo (`file_sd_configs`) para registrar o dar de baja targets `:9100` sin reiniciar Prometheus.
3. **Configuración post-despliegue (`Ansible`):** El pipeline encadena los playbooks `monitoring-siem-agents.yml` (fuerza IPv4 en APT, despliega **Wazuh Agent**, **Prometheus Node Exporter** y **Promtail** hacia Loki) y `portainer-agent.yml` (instala Docker Engine si falta y levanta `portainer/agent` en los nodos marcados con `docker = true`).

---

## 🔐 Seguridad, RBAC e Higiene de Secretos

- **Principio de menor privilegio (Proxmox RBAC):** En lugar de utilizar `root@pam`, OpenTofu opera con un usuario dedicado (`tofu@pve`) y un rol personalizado (`TofuProv`) acotado exclusivamente a gestión de VMs/LXC, almacenamiento y red.
- **Aislamiento de credenciales y estado:** Los archivos `*.tfvars`, `*.tfstate`, `inventory.ini`, `ansible.cfg` y `prometheus_targets.json` generados en tiempo de ejecución están excluidos mediante `.gitignore` y nunca se versionan en el repositorio.
- **Variables sensibles:** El token de API está declarado con `sensitive = true` en `variables.tf` para evitar su exposición en los logs de salida del runner.

---

## 📂 Estructura del Módulo

| Archivo | Descripción |
| :--- | :--- |
| `providers.tf` | Configuración de los providers `bpg/proxmox` (`~> 0.70`) y `hashicorp/local` (`~> 2.5`) con restricción de versión `>= 1.6.0`. |
| `variables.tf` | Definición tipada de credenciales (`proxmox_endpoint`, `proxmox_api_token`, `ssh_public_key`) y del mapa declarativo `lxcs` (`map(object)`). |
| `terraform.tfvars.example` | Plantilla sanitizada de referencia para inicializar entornos locales o runners de CI/CD. |
| `main.tf` | Definición declarativa de `proxmox_virtual_environment_container` iterado con `for_each`, cómputo, almacenamiento, red `vmbr0`, DNS e inyección de llaves SSH. |
| `outputs.tf` | Exportación de `lxc_ips` y recursos `local_file` para generar `ansible.cfg`, `inventory.ini` y `prometheus_targets.json`. |
| `.gitignore` | Exclusión de estado local (`.tfstate`), credenciales (`.tfvars`) y artefactos generados en tiempo de ejecución. |

---

## 🚀 Ejecución Local

```bash
# 1. Crear archivo de variables a partir de la plantilla
cp terraform.tfvars.example terraform.tfvars

# 2. Inicializar providers y validar formato y sintaxis
tofu init
tofu fmt -check
tofu validate

# 3. Previsualizar plan y aplicar infraestructura
tofu plan
tofu apply

# 4. Ejecutar playbooks de Ansible sobre el inventario generado
ansible-playbook ../Ansible/Playbooks/monitoring-siem-agents.yml
ansible-playbook ../Ansible/Playbooks/portainer-agent.yml
```

---

## 🗺 Roadmap de Evolución

- [x] **Aprovisionamiento dinámico con `for_each`:** Gestionar el ciclo de vida completo (alta, modificación y destrucción) de contenedores LXC mediante mapas declarativos en `variables.tf` e integración automática con Ansible y Prometheus.
- [ ] **Modularización reutilizable:** Abstraer los recursos de VMs y contenedores LXC en módulos independientes (`modules/proxmox-lxc` y `modules/proxmox-vm`).
- [ ] **Remote State Backend:** Migrar `terraform.tfstate` desde el almacenamiento local del runner hacia un backend remoto compatible con S3 (MinIO) con bloqueo de estado (*state locking*).
- [ ] **Separación de etapas CI:** Incorporar un paso previo de `tofu plan` en *Pull Requests* antes de ejecutar `tofu apply` en `main`.
