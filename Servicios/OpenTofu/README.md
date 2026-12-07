# Aprovisionamiento de Infraestructura con OpenTofu y Ansible

Automatización del ciclo de vida de máquinas virtuales y contenedores en **Proxmox VE** mediante **OpenTofu** (Infrastructure as Code), **Cloud-Init** y **Ansible**, orquestada desde **Forgejo Actions**.

## Arquitectura y Flujo CI/CD

~~~mermaid
flowchart LR
    A[Git Push] --> B[Forgejo Repo]
    B --> C[Forgejo Runner :host]
    C --> D[OpenTofu Apply]
    D -->|API Proxmox VE| E[VM / LXC + Cloud-Init]
    D -->|local_file| F[inventory.ini]
    F --> G[Ansible Playbooks]
    G --> E
~~~

1. **Aprovisionamiento declarativo:** OpenTofu se conecta a la API de Proxmox VE mediante el provider `bpg/proxmox` usando un rol con privilegios mínimos (`TofuProv`) y clona una plantilla base Debian con Cloud-Init.
2. **Inventario dinámico:** Al finalizar el despliegue, el recurso `local_file` genera automáticamente `inventory.ini` con la IP y el usuario de administración de los nodos creados.
3. **Configuración post-despliegue:** Ansible toma ese inventario generado en tiempo de ejecución para aplicar hardening, instalar agentes de monitoreo (Wazuh, Node Exporter, Promtail) o desplegar servicios Docker.

## Estructura de Archivos

| Archivo | Propósito |
| :--- | :--- |
| `providers.tf` | Declaración de providers (`bpg/proxmox` y `hashicorp/local`) y versión mínima de OpenTofu. |
| `variables.tf` | Definición de variables de entrada (`proxmox_endpoint`, `proxmox_api_token`, `ssh_public_key`). |
| `terraform.tfvars.example` | Plantilla de referencia para credenciales y rutas locales (los `.tfvars` reales están excluidos en `.gitignore`). |
| `main.tf` | Definición del recurso `proxmox_virtual_environment_vm`, hardware, red e inicialización Cloud-Init. |
| `outputs.tf` | Exportación de ID/IPs y generación automática del archivo `inventory.ini` para Ansible. |

## Uso Local

~~~bash
cp terraform.tfvars.example terraform.tfvars
# Completar endpoint, token de API y ruta de llave pública SSH en terraform.tfvars

tofu init
tofu plan
tofu apply
ansible-playbook -i inventory.ini ../Ansible/Playbooks/monitoring-siem-agents.yml
~~~
