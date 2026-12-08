# Aprovisionamiento Declarativo de Contenedores LXC (OpenTofu + Ansible + Forgejo Actions)

Flujo **GitOps** completo para gestionar el ciclo de vida de contenedores LXC en un clúster **Proxmox VE** de dos nodos (`frankdevlab` y `frankbluelab`). Un `git push` sobre `main` dispara un runner autoalojado que valida, aprovisiona o destruye contenedores de forma declarativa y los integra automáticamente al stack de observabilidad y seguridad.

## Arquitectura del Pipeline

```mermaid
flowchart LR
    A[git push main] --> B[Forgejo Runner LXC]
    B --> C[tofu fmt / validate / apply]
    C --> D[Proxmox VE API]
    C --> E[inventory.ini + prometheus_targets.json]
    E -->|SCP| F[Prometheus file_sd_configs]
    E --> G[Ansible Playbooks]
    G --> H[Wazuh Agent + Node Exporter + Promtail]
    G --> I[Docker Engine + Portainer Agent]
cd ~/proyectos/Homelab

python3 - << 'EOF'
from pathlib import Path

bt = "`" * 3
readme = f"""# Aprovisionamiento Declarativo de Contenedores LXC (OpenTofu + Ansible + Forgejo Actions)

Flujo **GitOps** completo para gestionar el ciclo de vida de contenedores LXC en un clúster **Proxmox VE** de dos nodos (`frankdevlab` y `frankbluelab`). Un `git push` sobre `main` dispara un runner autoalojado que valida, aprovisiona o destruye contenedores de forma declarativa y los integra automáticamente al stack de observabilidad y seguridad.

## Arquitectura del Pipeline

{bt}mermaid
flowchart LR
    A[git push main] --> B[Forgejo Runner LXC]
    B --> C[tofu fmt / validate / apply]
    C --> D[Proxmox VE API]
    C --> E[inventory.ini + prometheus_targets.json]
    E -->|SCP| F[Prometheus file_sd_configs]
    E --> G[Ansible Playbooks]
    G --> H[Wazuh Agent + Node Exporter + Promtail]
    G --> I[Docker Engine + Portainer Agent]
{bt}

## Características Principales

* **Gestión dinámica con `for_each` (`variables.tf` / `main.tf`):** Alta, actualización in-place (CPU, RAM, DNS) y destrucción limpia (`purge_on_destroy`) a partir de un único mapa declarativo de contenedores.
* **Puente automático IaC → Configuration Management (`outputs.tf`):** OpenTofu genera al vuelo `ansible.cfg` e `inventory.ini` segmentando los hosts en grupos (`[tofu_lxcs]`, `[monitored_hosts]`, `[docker_nodes]`).
* **Service Discovery dinámico en Prometheus:** Exportación automática de `prometheus_targets.json` hacia el nodo de monitoreo (`file_sd_configs`), registrando y dando de baja targets `:9100` sin reiniciar el servicio.
* **Configuración Día 2 automatizada con Ansible:**
  * `monitoring-siem-agents.yml`: fuerza IPv4 en APT para evitar *timeouts* en LXC, instala y registra **Wazuh Agent** contra el Manager, levanta **Prometheus Node Exporter** y configura **Promtail** hacia Loki.
  * `portainer-agent.yml`: instala **Docker Engine** si el contenedor nace sin él y despliega `portainer/agent` de forma idempotente.
* **Gates de calidad en CI/CD (`.forgejo/workflows/deploy.yml`):** Validación obligatoria de formato (`tofu fmt -check`) y sintaxis (`tofu validate`) antes de aplicar cambios sobre la infraestructura.

## Estructura de Archivos

* `main.tf`: Recurso `proxmox_virtual_environment_container` iterado con `for_each`, red, DNS explícito e inyección de llave SSH.
* `variables.tf`: Definición tipada (`map(object(...))`) del catálogo de contenedores LXC.
* `outputs.tf`: Generación declarativa de inventario de Ansible, configuración SSH y targets JSON para Prometheus.
* `terraform.tfvars.example`: Plantilla de credenciales y parámetros de conexión a la API de Proxmox.
"""

Path("Servicios/OpenTofu/README.md").write_text(readme)
print("README.md generado correctamente")
