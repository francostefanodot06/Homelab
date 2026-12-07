<div align="center">

# 🖥️ Homelab Infrastructure — Multi-Node Proxmox VE, IaC & SecOps

**Infraestructura self-hosted de alta disponibilidad energética, observabilidad centralizada, automatización declarativa (IaC) y monitoreo de seguridad (SIEM) desplegada sobre un clúster Proxmox VE de dos nodos.**

![Proxmox VE](https://img.shields.io/badge/Proxmox_VE-E57000?style=for-the-badge&logo=proxmox&logoColor=white)
![Linux](https://img.shields.io/badge/Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black)
![MikroTik](https://img.shields.io/badge/MikroTik_RouterOS-293239?style=for-the-badge&logo=mikrotik&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white)
![Ansible](https://img.shields.io/badge/Ansible-EE0000?style=for-the-badge&logo=ansible&logoColor=white)
![Prometheus](https://img.shields.io/badge/Prometheus-E6522C?style=for-the-badge&logo=prometheus&logoColor=white)
![Grafana](https://img.shields.io/badge/Grafana-F46800?style=for-the-badge&logo=grafana&logoColor=white)
![Wazuh](https://img.shields.io/badge/Wazuh_SIEM-00A9E0?style=for-the-badge&logo=wazuh&logoColor=white)
![Python](https://img.shields.io/badge/FastAPI_&_Python-3776AB?style=for-the-badge&logo=python&logoColor=white)

</div>

---

## 🗺️ Arquitectura General del Clúster

> El archivo fuente editable de este diagrama se encuentra en [`docs/arquitectura-homelab.excalidraw`](docs/arquitectura-homelab.excalidraw).

![Arquitectura del Homelab](docs/img/arquitectura-homelab.png)

---

## ⚙️ Hardware & Topología Física

| Rol | Hostname | Procesador | Memoria RAM | Almacenamiento | Extras / Energía |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Nodo Principal (Compute & NAS)** | `frankdevlab` | AMD Ryzen 7 2700X (8C/16T) | 32 GB DDR4 3200 MHz | NVMe M.2 + SATA SSDs + 4× HDD (NAS) | AMD Radeon RX 9060 XT 16GB · PSU 750W 80+ Gold |
| **Nodo Secundario (Security & Edge)** | `frankbluelab` | Intel Core (Lenovo ThinkCentre) | 16 GB DDR4 | SSD Local (`local-lvm`) | Operación 24/7 de bajo consumo para SIEM y Edge |
| **Core Routing, Firewall & VPN** | `mikrotik-hex` | MIPS 880 MHz (2C/4T) | 256 MB | NAND | RouterOS 7 · Hardware Offloading · WireGuard nativo |
| **Protección Eléctrica** | `ups-lyonn` | — | — | — | Lyonn CTB-1200 · Apagado escalonado vía NUT (`5m` / `6m`) |

---

## 🧩 Catálogo Completo de Servicios

### 🏗️ Virtualización, Almacenamiento & Energía
| Servicio | Logo | Nodo | Despliegue | Función en la Infraestructura |
| :--- | :---: | :--- | :--- | :--- |
| **Proxmox VE** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/proxmox.svg" width="24"/> | `frankdevlab` / `frankbluelab` | Bare-Metal | Hipervisor Type-1 gestionando contenedores LXC y VMs aisladas. |
| **Proxmox Backup Server** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/proxmox.svg" width="24"/> | `frankdevlab` | LXC / VM | Copias de seguridad incrementales nocturnas con deduplicación y retención. |
| **Network UPS Tools (NUT)** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/linux.svg" width="24"/> | Ambos Nodos | Nativo (`systemd`) | `frankdevlab` actúa como Master USB del UPS Lyonn; `frankbluelab` como Netclient con apagado escalonado y alertas por `ntfy`. |

### 🛡️ Redes, Acceso Remoto & SecOps
| Servicio | Logo | Nodo | Despliegue | Función en la Infraestructura |
| :--- | :---: | :--- | :--- | :--- |
| **MikroTik hEX S** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/mikrotik.svg" width="24"/> | Edge Router | RouterOS 7 | Enrutamiento troncal, firewall stateful y segmentación de tráfico. |
| **WireGuard VPN** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/wireguard.svg" width="24"/> | Edge Router | RouterOS 7 | Acceso remoto cifrado con reglas de firewall granulares por peer (aislamiento estricto de subred). |
| **Tailscale** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/tailscale.svg" width="24"/> | `frankdevlab` | LXC / Host | Red mesh de respaldo para administración fuera de banda. |
| **Nginx Proxy Manager** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/nginx-proxy-manager.svg" width="24"/> | `frankbluelab` | LXC | Reverse proxy con terminación SSL/TLS automatizada y control de acceso. |
| **AdGuard Home** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/adguard-home.svg" width="24"/> | `frankdevlab` | LXC | Resolución DNS interna (Split-DNS) y bloqueo de rastreadores a nivel de red. |
| **Wazuh SIEM** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/wazuh.svg" width="24"/> | `frankbluelab` | LXC Dedicado | Manager, Indexer y Dashboard con **22 agentes activos** (HIDS, FIM y correlación de eventos). |
| **Authentik** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/authentik.svg" width="24"/> | `frankbluelab` | LXC / Docker | Proveedor de identidad (SSO / OAuth2 / OIDC) para servicios internos. |
| **Vaultwarden** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/vaultwarden.svg" width="24"/> | `frankdevlab` | LXC / Docker | Gestor de contraseñas y secretos compatible con Bitwarden. |

### 📊 Observabilidad & Monitoreo
| Servicio | Logo | Nodo | Despliegue | Función en la Infraestructura |
| :--- | :---: | :--- | :--- | :--- |
| **Prometheus** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/prometheus.svg" width="24"/> | `frankdevlab` | LXC Docker | Recolección de series temporales con **26 endpoints activos** (`node_exporter` y `nut_exporter`). |
| **Grafana** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/grafana.svg" width="24"/> | `frankdevlab` | LXC Docker | Dashboards unificados de métricas de hardware, contenedores, red y autonomía de UPS. |
| **Loki + Promtail** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/grafana-loki.svg" width="24"/> | Flota Completa | Docker + Agentes | Agregación centralizada de logs de `systemd-journal`, `/var/log/auth.log` y contenedores. |
| **cAdvisor** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/docker.svg" width="24"/> | `frankdevlab` | LXC Docker | Telemetría de CPU, memoria y red por contenedor Docker. |
| **Uptime Kuma** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/uptime-kuma.svg" width="24"/> | `frankbluelab` | LXC | Monitoreo sintético HTTP/TCP y verificación continua de disponibilidad. |

### 🤖 Automatización, IaC & AIOps
| Servicio | Logo | Nodo | Despliegue | Función en la Infraestructura |
| :--- | :---: | :--- | :--- | :--- |
| **Ansible + Semaphore UI** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/semaphore.svg" width="24"/> | `frankdevlab` | LXC | Orquestación declarativa para creación de LXCs vía API, hardening y despliegue masivo de agentes. |
| **Forgejo** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/forgejo.svg" width="24"/> | `frankdevlab` | LXC | Servidor Git self-hosted sincronizado con los runners de Semaphore. |
| **Portainer CE + Agents** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/portainer.svg" width="24"/> | Ambos Nodos | Docker | Plano de control centralizado administrando **5 entornos Docker** aislados mediante `portainer_agent`. |
| **Puck SRE Assistant** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/fastapi.svg" width="24"/> | `frankdevlab` | LXC Python | Agente SRE local (FastAPI + SQLite) conectado a Portainer API, Prometheus, Loki y SMART. |
| **Ollama + Open WebUI** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/ollama.svg" width="24"/> | `frankdevlab` | LXC | Inferencia de modelos LLM locales e interfaz web para diagnóstico asistido del clúster. |
| **ntfy** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/ntfy.svg" width="24"/> | `frankdevlab` | LXC Docker | Servidor self-hosted de notificaciones push en tiempo real para alertas de UPS, SIEM y Puck. |

### 🎬 Multimedia, Nube Personal & Dashboard
| Servicio | Logo | Nodo | Despliegue | Función en la Infraestructura |
| :--- | :---: | :--- | :--- | :--- |
| **Homepage** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/homepage.svg" width="24"/> | `frankdevlab` | LXC Docker | Portal central con tema Catppuccin y widgets en vivo (Proxmox, Portainer, Wazuh, AdGuard). |
| **Jellyfin** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/jellyfin.svg" width="24"/> | `frankdevlab` | LXC | Streaming multimedia con aceleración por hardware y Direct Play. |
| **Navidrome** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/navidrome.svg" width="24"/> | `frankdevlab` | LXC Docker | Servidor de streaming de audio compatible con Subsonic y bibliotecas aisladas por usuario. |
| **Immich** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/immich.svg" width="24"/> | `frankdevlab` | LXC | Respaldo automático de fotos/videos con búsqueda semántica e indexación local. |
| **Nextcloud & Seafile** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/nextcloud.svg" width="24"/> | `frankdevlab` | LXC | Almacenamiento en la nube privada, sincronización de archivos y calendario/contactos. |
| **Crafty Controller** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/minecraft.svg" width="24"/> | `frankdevlab` | LXC | Gestión de servidores Minecraft Java con respaldos programados. |

---

## 📸 Vistas del Entorno

### Dashboard Principal (`Homepage`)
![Homepage Dashboard](docs/img/homepage-dashboard.png)

### Seguridad y Detección de Intrusiones (`Wazuh SIEM` — 22 Agentes)
![Wazuh SIEM](docs/img/wazuh-siem.png)

### Observabilidad del Clúster y UPS (`Grafana + Prometheus`)
![Grafana Dashboard](docs/img/grafana-observability.png)

---

## 🔒 Decisiones de Seguridad y Diseño

1. **Aislamiento de Red por Peer en WireGuard**: Los clientes externos tienen reglas `forward` explícitas en MikroTik limitadas exclusivamente a las IPs y puertos necesarios (`TCP 8096` para Jellyfin y `TCP 4533` para Navidrome), seguidas de una regla `drop` por defecto que bloquea cualquier acceso lateral a los nodos Proxmox o paneles de administración.
2. **Apagado Ordenado ante Cortes Eléctricos (NUT)**: Ante una pérdida de suministro eléctrico superior a 60 segundos, `frankdevlab` notifica vía `ntfy`, apaga primero el nodo secundario `frankbluelab` y luego inicia su propia secuencia de apagado limpio antes de agotar la batería del UPS Lyonn CTB-1200.
3. **Gestión Centralizada sin Exposición de Sockets**: Ningún demonio Docker expone `TCP 2375` sin cifrar; todos los nodos Docker se conectan al plano de control de Portainer CE mediante `portainer_agent` con TLS mutuo.
4. **Cero Secretos en Git**: Todas las configuraciones emplean variables de entorno (`.env.example`) y credenciales cifradas en **Semaphore Key Store**.
