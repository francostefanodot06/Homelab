# 🏗️ Infraestructura como Código (IaC) y Automatización CI/CD

Este módulo implementa **Infraestructura como Código (IaC)** para eliminar intervenciones manuales y garantizar despliegues reproducibles sobre el clúster **Proxmox VE** de dos nodos (`frankdevlab` y `frankbluelab`). Se utiliza **Ansible** para el aprovisionamiento declarativo de contenedores LXC (Debian 12/13) y **Semaphore UI** (sincronizado con **Forgejo** y **GitHub**) como motor de ejecución CI/CD.

![Ejecución de Tareas en Semaphore](/Servicios/Assets/tareas-semaphore.png)

*Interfaz de Task Templates en Semaphore evidenciando la ejecución de los pipelines de creación, hardening, despliegue de agentes y sincronización sobre FrankDevLab y FrankBlueLab.*

## 🛠️ Stack Tecnológico
- **Hipervisor Multi-Nodo:** Proxmox VE (`frankdevlab` y `frankbluelab`).
- **Control de Versiones & CI/CD:** Forgejo / GitHub + Ansible Semaphore.
- **Gestión de Configuración:** Ansible (`community.general.proxmox`, `community.docker`, `lucasheld.uptime_kuma`).
- **Seguridad y Redes:** Hardening de OpenSSH, Fail2ban, Tailscale VPN Mesh y Wazuh Agent (HIDS/FIM).
- **Observabilidad & Contenedores:** Prometheus `node_exporter`, Grafana `promtail`, `portainer_agent` y actualizaciones efímeras con Watchtower.

## 📂 Arquitectura del Pipeline y Playbooks

El flujo de trabajo automatizado dentro de `Playbooks/` cubre todo el ciclo de vida de ambos nodos del clúster:

### Fase 1: Aprovisionamiento de Infraestructura (`Playbooks/lxc-api-create.yml`)
- Interactúa directamente con la API REST de Proxmox VE para aprovisionar contenedores LXC tanto en `frankdevlab` como en `frankbluelab` sin necesidad de acceso SSH previo.
- Asigna recursos dinámicamente (CPU, RAM, disco y red) e inyecta la directiva `nesting=1` para soportar cargas de trabajo con Docker.

### Fase 2: Hardening y Configuración Zero-Network (`Playbooks/lxc-provision.yml`)
En lugar de depender de credenciales por defecto expuestas a la red, este playbook se ejecuta a través del host físico mediante `pct exec`:
- **Sincronización:** Establece la zona horaria del contenedor en `America/Argentina/Buenos_Aires`.
- **Seguridad Perimetral:** Instala Fail2ban y endurece OpenSSH deshabilitando la autenticación por contraseña (`PasswordAuthentication no`) y el acceso root directo (`PermitRootLogin prohibit-password`).
- **Identidad:** Inyecta automáticamente la llave pública SSH (`semaphore_key.pub`) de Ansible Semaphore para delegar la gestión continua.
- **Redes:** Habilita dispositivos TUN (`/dev/net/tun`) en la configuración del LXC y despliega Tailscale para acceso sobre la red Mesh.

### Fase 3: Agentes de Monitoreo y Seguridad (`Playbooks/monitoring-siem-agents.yml`)
- **Telemetría de Sistema y Logs:** Instala y habilita `prometheus-node-exporter` y `promtail` apuntando al stack central de Prometheus y Grafana Loki.
- **Seguridad HIDS/FIM:** Registra automáticamente los nodos y contenedores LXC de `frankdevlab` y `frankbluelab` en el servidor **Wazuh SIEM**.

### Fase 4: Plano de Control Docker (`Playbooks/portainer-agent.yml`)
- Despliega `portainer_agent` en los entornos Docker secundarios para administrarlos centralizadamente desde Portainer CE.

### Fase 5: Mantenimiento Continuo (`Playbooks/docker-update.yml`)
- Orquesta el ciclo de vida de los stacks contenerizados ejecutando **Watchtower** de manera efímera mediante los flags `--run-once` y `--cleanup`, manteniendo las imágenes actualizadas sin dejar procesos residuales.

### Fase 6: Sincronización de Monitoreo Sintético (`Playbooks/uptime-kuma-sync.yml`)
- Aprovisiona y actualiza de forma idempotente vía API los checks HTTP/TCP/Ping de los servicios críticos en **Uptime Kuma**.

## 🚀 Ejecución Manual (Fuera de Semaphore)

```bash
cp inventory.example.ini inventory.ini
ansible-playbook -i inventory.ini Playbooks/monitoring-siem-agents.yml
```