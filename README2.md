<div align="center">

# 🖥️ Homelab Infrastructure — Multi-Node Proxmox VE, IaC & SecOps

**Infraestructura self-hosted de alta disponibilidad energética, observabilidad centralizada, automatización declarativa (IaC), monitoreo de seguridad (SIEM) y operaciones asistidas por IA (AIOps) desplegada sobre un clúster Proxmox VE de dos nodos.**

<!-- Core, Virtualization & IaC -->
![Proxmox VE](https://img.shields.io/badge/Proxmox_VE-E57000?style=for-the-badge&logo=proxmox&logoColor=white)
![Linux](https://img.shields.io/badge/Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black)
![MikroTik](https://img.shields.io/badge/MikroTik_RouterOS-293239?style=for-the-badge&logo=mikrotik&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white)
![Portainer](https://img.shields.io/badge/Portainer-13BEF9?style=for-the-badge&logo=portainer&logoColor=white)
![Ansible](https://img.shields.io/badge/Ansible-EE0000?style=for-the-badge&logo=ansible&logoColor=white)
![Semaphore UI](https://img.shields.io/badge/Semaphore_CI%2FCD-005057?style=for-the-badge&logo=ansible&logoColor=white)
![Forgejo](https://img.shields.io/badge/Forgejo-FB923C?style=for-the-badge&logo=forgejo&logoColor=white)

<!-- Networking, Security & Identity -->
![Wazuh SIEM](https://img.shields.io/badge/Wazuh_SIEM-00A9E0?style=for-the-badge&logo=wazuh&logoColor=white)
![WireGuard](https://img.shields.io/badge/WireGuard-88171A?style=for-the-badge&logo=wireguard&logoColor=white)
![Tailscale](https://img.shields.io/badge/Tailscale-242424?style=for-the-badge&logo=tailscale&logoColor=white)
![Authentik](https://img.shields.io/badge/Authentik_SSO-FD4B2D?style=for-the-badge&logo=authentik&logoColor=white)
![Nginx Proxy Manager](https://img.shields.io/badge/Nginx_Proxy_Manager-F15833?style=for-the-badge&logo=nginxproxymanager&logoColor=white)
![AdGuard Home](https://img.shields.io/badge/AdGuard_Home-68BC71?style=for-the-badge&logo=adguard&logoColor=white)
![Vaultwarden](https://img.shields.io/badge/Vaultwarden-175DDC?style=for-the-badge&logo=bitwarden&logoColor=white)

<!-- Observability, AIOps & Apps -->
![Prometheus](https://img.shields.io/badge/Prometheus-E6522C?style=for-the-badge&logo=prometheus&logoColor=white)
![Grafana](https://img.shields.io/badge/Grafana-F46800?style=for-the-badge&logo=grafana&logoColor=white)
![Loki](https://img.shields.io/badge/Grafana_Loki-F46800?style=for-the-badge&logo=grafana&logoColor=white)
![FastAPI](https://img.shields.io/badge/FastAPI-009688?style=for-the-badge&logo=fastapi&logoColor=white)
![Ollama](https://img.shields.io/badge/Ollama_LLM-FFFFFF?style=for-the-badge&logo=ollama&logoColor=black)
![SQLite](https://img.shields.io/badge/SQLite-003B57?style=for-the-badge&logo=sqlite&logoColor=white)
![ntfy](https://img.shields.io/badge/ntfy_Alerts-338574?style=for-the-badge&logo=ntfy&logoColor=white)
![Jellyfin](https://img.shields.io/badge/Jellyfin-00A4DC?style=for-the-badge&logo=jellyfin&logoColor=white)
![Navidrome](https://img.shields.io/badge/Navidrome-0084FF?style=for-the-badge&logo=musicbrainz&logoColor=white)
![Immich](https://img.shields.io/badge/Immich-4250AF?style=for-the-badge&logo=immich&logoColor=white)
![Nextcloud](https://img.shields.io/badge/Nextcloud-0082C9?style=for-the-badge&logo=nextcloud&logoColor=white)

<br/>

<!-- Cluster Scale & Telemetry Badges -->
![Nodes](https://img.shields.io/badge/Proxmox_Cluster-2_Nodos-E57000?style=flat-square)
![SIEM Agents](https://img.shields.io/badge/Wazuh_SIEM-22_Agentes_Activos-00A9E0?style=flat-square)
![Prometheus Targets](https://img.shields.io/badge/Prometheus-26_Endpoints-E6522C?style=flat-square)
![Portainer Envs](https://img.shields.io/badge/Portainer-5_Entornos_Docker-13BEF9?style=flat-square)
![Power Protection](https://img.shields.io/badge/UPS_NUT-Apagado_Escalonado-A6E3A1?style=flat-square)

</div>

---

## 🗺️ Arquitectura General del Clúster

> El archivo fuente editable de este diagrama se encuentra en [`docs/arquitectura-homelab.excalidraw`](docs/arquitectura-homelab.excalidraw).

![Arquitectura del Homelab](docs/img/arquitectura-homelab.png)

---

## ⚙️ Hardware, Almacenamiento & Topología Física

| Rol | Hostname | Procesador | Memoria RAM | Almacenamiento por Tiers | Extras / Energía |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Nodo Principal (Compute & NAS)** | `frankdevlab` | AMD Ryzen 7 2700X (8C/16T) | 32 GB DDR4 3200 MHz | **Tier 1 (NVMe):** SO Proxmox + LXCs críticos<br/>**Tier 2 (SATA SSDs):** Stacks Docker + Bases de datos<br/>**Tier 3 (4× HDD):** Pool NAS multimedia y backups | AMD Radeon RX 9060 XT 16GB · PSU 750W 80+ Gold |
| **Nodo Secundario (Security & Edge)** | `frankbluelab` | Intel Core (Lenovo ThinkCentre) | 16 GB DDR4 | **SSD Local (`local-lvm`):** Wazuh SIEM, Edge Proxy y SSO | Operación 24/7 de bajo consumo para seguridad y acceso |
| **Core Routing, Firewall & VPN** | `mikrotik-hex` | MIPS 880 MHz (2C/4T) | 256 MB | NAND Flash | RouterOS 7 · Hardware Offloading · WireGuard nativo |
| **Protección Eléctrica** | `ups-lyonn` | — | — | — | Lyonn CTB-1200 · Apagado escalonado vía NUT (`5m` / `6m`) |

---

## 🧩 Catálogo Completo de Servicios

### 🏗️ Virtualización, Almacenamiento & Energía
| Servicio | Logo | Nodo | Despliegue | Puerto / Protocolo | Función en la Infraestructura |
| :--- | :---: | :--- | :--- | :--- | :--- |
| **Proxmox VE** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/proxmox.svg" width="24"/> | `frankdevlab` / `frankbluelab` | Bare-Metal | `TCP 8006` | Hipervisor Type-1 gestionando contenedores LXC privilegiados/no privilegiados y VMs. |
| **Proxmox Backup Server** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/proxmox.svg" width="24"/> | `frankdevlab` | LXC / VM | `TCP 8007` | Copias de seguridad incrementales nocturnas con deduplicación, verificación y retención GFS. |
| **Network UPS Tools (NUT)** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/linux.svg" width="24"/> | Ambos Nodos | Nativo (`systemd`) | `TCP 3493` | `frankdevlab` actúa como Master USB del UPS Lyonn; `frankbluelab` como Netclient con apagado escalonado y alertas por `ntfy`. |

### 🛡️ Redes, Acceso Remoto & SecOps
| Servicio | Logo | Nodo | Despliegue | Puerto / Protocolo | Función en la Infraestructura |
| :--- | :---: | :--- | :--- | :--- | :--- |
| **MikroTik hEX S** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/mikrotik.svg" width="24"/> | Edge Router | RouterOS 7 | — | Enrutamiento troncal, firewall stateful, NAT y aislamiento entre subredes. |
| **WireGuard VPN** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/wireguard.svg" width="24"/> | Edge Router | RouterOS 7 | `UDP 51820` | Acceso remoto cifrado con reglas `forward` granulares por peer (acceso exclusivo a servicios multimedia sin visibilidad de la LAN). |
| **Tailscale** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/tailscale.svg" width="24"/> | `frankdevlab` | LXC / Host | Mesh VPN | Red privada de respaldo (Subnet Router) para administración fuera de banda y acceso móvil. |
| **Nginx Proxy Manager** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/nginx-proxy-manager.svg" width="24"/> | `frankbluelab` | LXC | `TCP 80/443` | Reverse proxy centralizado con terminación SSL/TLS automatizada y listas de control de acceso. |
| **AdGuard Home** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/adguard-home.svg" width="24"/> | `frankdevlab` | LXC | `UDP/TCP 53` | Resolución Split-DNS interna (`*.homelab.local`) y bloqueo de rastreadores/telemetría en toda la red. |
| **Wazuh SIEM** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/wazuh.svg" width="24"/> | `frankbluelab` | LXC Dedicado | `TCP 1514/1515` | Manager, Indexer y Dashboard con **22 agentes activos** (HIDS, File Integrity Monitoring y correlación de eventos). |
| **Authentik** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/authentik.svg" width="24"/> | `frankbluelab` | LXC / Docker | `TCP 9000/9443` | Proveedor de identidad (SSO / OAuth2 / OIDC) y autenticación centralizada para aplicaciones internas. |
| **Vaultwarden** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/vaultwarden.svg" width="24"/> | `frankdevlab` | LXC / Docker | `TCP 80` (Proxied) | Bóveda self-hosted de contraseñas, claves TOTP y secretos compatible con clientes Bitwarden. |

### 📊 Observabilidad & Monitoreo
| Servicio | Logo | Nodo | Despliegue | Puerto / Protocolo | Función en la Infraestructura |
| :--- | :---: | :--- | :--- | :--- | :--- |
| **Prometheus** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/prometheus.svg" width="24"/> | `frankdevlab` | LXC Docker | `TCP 9090` | Recolección de series temporales con **26 endpoints activos** (`node_exporter` y `nut_exporter`). |
| **Grafana** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/grafana.svg" width="24"/> | `frankdevlab` | LXC Docker | `TCP 3000` | Dashboards unificados de métricas de hardware, contenedores, red, SMART y autonomía de batería UPS. |
| **Loki + Promtail** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/grafana-loki.svg" width="24"/> | Flota Completa | Docker + Agentes | `TCP 3100` | Agregación centralizada de logs de `systemd-journal`, `/var/log/auth.log` y salidas de contenedores. |
| **cAdvisor** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/docker.svg" width="24"/> | `frankdevlab` | LXC Docker | `TCP 8080` | Telemetría granular de CPU, memoria, I/O y red por contenedor Docker. |
| **Uptime Kuma** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/uptime-kuma.svg" width="24"/> | `frankbluelab` | LXC | `TCP 3001` | Monitoreo sintético HTTP/TCP/ICMP y disparo de notificaciones push ante caídas de servicio. |

### 🤖 Automatización, IaC & AIOps
| Servicio | Logo | Nodo | Despliegue | Puerto / Protocolo | Función en la Infraestructura |
| :--- | :---: | :--- | :--- | :--- | :--- |
| **Ansible + Semaphore UI** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/semaphore.svg" width="24"/> | `frankdevlab` | LXC | `TCP 3000` | Orquestación declarativa para creación de LXCs vía API de Proxmox, hardening y despliegue masivo de agentes. |
| **Forgejo** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/forgejo.svg" width="24"/> | `frankdevlab` | LXC | `TCP 3000 / SSH 22` | Servidor Git self-hosted para playbooks, manifiestos Compose y sincronización directa con Semaphore. |
| **Portainer CE + Agents** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/portainer.svg" width="24"/> | Ambos Nodos | Docker | `TCP 9000 / 9001` | Plano de control centralizado administrando **5 entornos Docker** aislados mediante `portainer_agent` con TLS mutuo. |
| **Puck SRE Assistant** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/fastapi.svg" width="24"/> | `frankdevlab` | LXC Python | `TCP 8000` | Asistente SRE local (FastAPI + SQLite) integrado con Portainer API, Prometheus, Loki, SMART y `ntfy`. |
| **Ollama + Open WebUI** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/ollama.svg" width="24"/> | `frankdevlab` | LXC | `TCP 11434 / 8080` | Inferencia de modelos LLM locales e interfaz web para diagnóstico asistido y análisis de logs. |
| **ntfy** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/ntfy.svg" width="24"/> | `frankdevlab` | LXC Docker | `TCP 8085` | Servidor self-hosted de notificaciones push en tiempo real para alertas críticas de UPS, SIEM y Puck. |

### 🎬 Multimedia, Nube Personal & Dashboard
| Servicio | Logo | Nodo | Despliegue | Puerto / Protocolo | Función en la Infraestructura |
| :--- | :---: | :--- | :--- | :--- | :--- |
| **Homepage** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/homepage.svg" width="24"/> | `frankdevlab` | LXC Docker | `TCP 3000` | Portal central con tema Catppuccin y widgets en tiempo real (Proxmox, Portainer, Wazuh, AdGuard). |
| **Jellyfin** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/jellyfin.svg" width="24"/> | `frankdevlab` | LXC | `TCP 8096` | Servidor multimedia con aceleración por hardware y clientes nativos (Infuse / TV) en Direct Play. |
| **Navidrome** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/navidrome.svg" width="24"/> | `frankdevlab` | LXC Docker | `TCP 4533` | Streaming musical compatible con Subsonic (Amperfy / Feishin / Ultrasonic) y bibliotecas aisladas por usuario. |
| **Immich** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/immich.svg" width="24"/> | `frankdevlab` | LXC | `TCP 2283` | Respaldo automático de fotos y videos desde dispositivos móviles con búsqueda semántica local. |
| **Nextcloud & Seafile** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/nextcloud.svg" width="24"/> | `frankdevlab` | LXC | `TCP 80` (Proxied) | Almacenamiento en la nube privada, sincronización de documentos y respaldo de archivos personales. |
| **Crafty Controller** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/minecraft.svg" width="24"/> | `frankdevlab` | LXC | `TCP 8443 / 25565` | Panel de administración y respaldos automáticos de servidores Minecraft Java. |

---

## 🔄 Flujos Críticos de Infraestructura

### 1. Pipeline de Observabilidad y Alertas
* **Métricas (`Pull`)**: Prometheus recolecta métricas cada `15s` desde **26 endpoints** (`prometheus-node-exporter` en hosts Proxmox y LXCs, `cAdvisor` para contenedores y `nut-exporter` para voltaje/carga/batería del UPS).
* **Logs (`Push`)**: `Promtail` instalado mediante Ansible en cada nodo envía en tiempo real `systemd-journal` y `/var/log/auth.log` hacia **Loki** (`:3100`), permitiendo correlación por `host` y `unit` desde **Grafana**.
* **Notificaciones (`Push`)**: Eventos críticos de disponibilidad (`Uptime Kuma`), energía (`NUT`) o anomalías detectadas por `Puck` se despachan hacia el servidor self-hosted **ntfy** con niveles de prioridad diferenciados.

### 2. Arquitectura AIOps — Puck SRE Assistant
* **Backend en FastAPI + Memoria Persistente SQLite**: Mantiene historial de incidencias, estado de servicios y contexto operativo del clúster.
* **Descubrimiento Multi-Entorno**: Consulta dinámicamente la API de **Portainer CE** para inspeccionar contenedores, estados de salud y logs en los **5 entornos Docker** del homelab sin necesidad de acceso SSH directo.
* **Diagnóstico Integral**: Cruza métricas de **Prometheus**, logs de **Loki** y estado físico de discos (`smartctl` / temperaturas) para asistir en tareas de troubleshooting desde **Open WebUI**.

### 3. Seguridad Perimetral y Zero-Trust VPN
* **Segmentación en WireGuard**: Los peers familiares/externos tienen acceso restringido mediante reglas `forward` explícitas en MikroTik únicamente hacia los puertos de **Jellyfin** (`TCP 8096`) y **Navidrome** (`TCP 4533`), seguidas de una regla `drop` por defecto que impide cualquier escaneo o movimiento lateral hacia la red de administración.
* **Correlación HIDS/FIM**: **Wazuh SIEM** en `frankbluelab` centraliza eventos de los **22 agentes**, auditando integridad de archivos críticos (`/etc`, binarios del sistema), intentos de autenticación SSH y escalada de privilegios (`sudo`).

### 4. Respaldos Automáticos y Continuidad Eléctrica
* **Estrategia de Backups**: **Proxmox Backup Server (PBS)** ejecuta snapshots nocturnos con deduplicación a nivel de bloques sobre todos los LXCs y VMs críticos.
* **Apagado Ordenado ante Cortes Eléctricos**: Ante una interrupción de energía superior a `60s`, `upssched` notifica vía **ntfy**, ordena el apagado limpio del nodo secundario `frankbluelab` a los `5 minutos` y apaga el nodo principal `frankdevlab` (junto con el pool NAS) a los `6 minutos` antes de agotar la batería del UPS Lyonn.

---

## 📁 Estructura del Repositorio

```text
Homelab/
├── README.md                                  # Documentación principal de la arquitectura
├── docs/
│   ├── arquitectura-homelab.excalidraw        # Diagrama editable en Excalidraw
│   └── img/                                   # Capturas sanitizadas del clúster
└── Servicios/
    ├── Ansible/                               # Playbooks de aprovisionamiento, hardening y agentes
    ├── Docker/                                # Stacks Compose parametrizados (.env.example)
    ├── NUT-UPS/                               # Configuración Master/Netclient y scripts upssched
    └── Puck-SRE/                              # Integración AIOps (FastAPI + Portainer + Prometheus)
```

---

## 📸 Vistas del Entorno

### Dashboard Principal (`Homepage`)
![Homepage Dashboard](docs/img/homepage-dashboard.png)

### Seguridad y Detección de Intrusiones (`Wazuh SIEM` — 22 Agentes)
![Wazuh SIEM](docs/img/wazuh-siem.png)

### Observabilidad del Clúster y UPS (`Grafana + Prometheus`)
![Grafana Dashboard](docs/img/grafana-observability.png)

---

## 🧭 Roadmap Técnico

* [ ] **Infrastructure as Code (Terraform)**: Gestión declarativa del estado de VMs y contenedores LXC sobre Proxmox VE complementando los playbooks de Ansible.
* [ ] **Orquestación de Contenedores (`k3s`)**: Despliegue de un clúster ligero de Kubernetes para cargas stateless y prácticas de manifiestos/Helm.
* [ ] **Telemetría Física del Rack (`ESP32`)**: Sensores ambientales de temperatura/humedad integrados con Prometheus y pantalla física de estado del clúster.
* [ ] **Integración SSO Completa**: Migración de todos los paneles administrativos detrás de **Authentik** (OIDC / ForwardAuth en Nginx Proxy Manager).
