<div align="center">

# 🖥️ Homelab Infrastructure — Multi-Node Proxmox VE, IaC, SecOps & AIOps

**Plataforma self-hosted de grado productivo con alta disponibilidad energética, observabilidad full-stack, automatización declarativa (IaC), monitoreo de seguridad (SIEM) y operaciones asistidas por IA mediante Model Context Protocol (MCP) sobre un clúster Proxmox VE de dos nodos.**

<!-- Virtualization, Infrastructure & IaC -->
![Proxmox VE](https://img.shields.io/badge/Proxmox_VE-E57000?style=for-the-badge&logo=proxmox&logoColor=white)
![Linux](https://img.shields.io/badge/Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black)
![MikroTik](https://img.shields.io/badge/MikroTik_RouterOS-293239?style=for-the-badge&logo=mikrotik&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white)
![Portainer](https://img.shields.io/badge/Portainer-13BEF9?style=for-the-badge&logo=portainer&logoColor=white)
![OpenTofu](https://img.shields.io/badge/OpenTofu-FFDA18?style=for-the-badge&logo=opentofu&logoColor=black)
![Ansible](https://img.shields.io/badge/Ansible-EE0000?style=for-the-badge&logo=ansible&logoColor=white)
![Semaphore UI](https://img.shields.io/badge/Semaphore_CI%2FCD-005057?style=for-the-badge&logo=ansible&logoColor=white)
![Forgejo](https://img.shields.io/badge/Forgejo-FB923C?style=for-the-badge&logo=forgejo&logoColor=white)

<!-- Networking, SecOps & Identity -->
![Wazuh SIEM](https://img.shields.io/badge/Wazuh_SIEM-00A9E0?style=for-the-badge&logo=wazuh&logoColor=white)
![WireGuard](https://img.shields.io/badge/WireGuard-88171A?style=for-the-badge&logo=wireguard&logoColor=white)
![Tailscale](https://img.shields.io/badge/Tailscale-242424?style=for-the-badge&logo=tailscale&logoColor=white)
![Authentik](https://img.shields.io/badge/Authentik_SSO-FD4B2D?style=for-the-badge&logo=authentik&logoColor=white)
![Nginx Proxy Manager](https://img.shields.io/badge/Nginx_Proxy_Manager-F15833?style=for-the-badge&logo=nginxproxymanager&logoColor=white)
![AdGuard Home](https://img.shields.io/badge/AdGuard_Home-68BC71?style=for-the-badge&logo=adguard&logoColor=white)
![Vaultwarden](https://img.shields.io/badge/Vaultwarden-175DDC?style=for-the-badge&logo=bitwarden&logoColor=white)

<!-- Observability & AIOps (MCP + Local LLM) -->
![Prometheus](https://img.shields.io/badge/Prometheus-E6522C?style=for-the-badge&logo=prometheus&logoColor=white)
![Grafana](https://img.shields.io/badge/Grafana-F46800?style=for-the-badge&logo=grafana&logoColor=white)
![Loki](https://img.shields.io/badge/Grafana_Loki-F46800?style=for-the-badge&logo=grafana&logoColor=white)
![Uptime Kuma](https://img.shields.io/badge/Uptime_Kuma-5CDD8B?style=for-the-badge&logo=uptimekuma&logoColor=black)
![Model Context Protocol](https://img.shields.io/badge/FastMCP_Protocol-11111B?style=for-the-badge&logo=anthropic&logoColor=white)
![FastAPI](https://img.shields.io/badge/FastAPI-009688?style=for-the-badge&logo=fastapi&logoColor=white)
![Ollama](https://img.shields.io/badge/Ollama_LLM-FFFFFF?style=for-the-badge&logo=ollama&logoColor=black)
![SQLite](https://img.shields.io/badge/SQLite-003B57?style=for-the-badge&logo=sqlite&logoColor=white)
![ntfy](https://img.shields.io/badge/ntfy_&_Discord_Alerts-338574?style=for-the-badge&logo=ntfy&logoColor=white)

<!-- Cloud, Productivity & Media -->
![Seafile](https://img.shields.io/badge/Seafile-EB8C00?style=for-the-badge&logo=files&logoColor=white)
![Vikunja](https://img.shields.io/badge/Vikunja-1971C2?style=for-the-badge&logo=checkmarx&logoColor=white)
![Planka](https://img.shields.io/badge/Planka_Kanban-026AA7?style=for-the-badge&logo=trello&logoColor=white)
![Memos](https://img.shields.io/badge/Memos-475569?style=for-the-badge&logo=markdown&logoColor=white)
![Stirling PDF](https://img.shields.io/badge/Stirling_PDF-E11D48?style=for-the-badge&logo=adobeacrobatreader&logoColor=white)
![Excalidraw](https://img.shields.io/badge/Excalidraw-6965DB?style=for-the-badge&logo=excalidraw&logoColor=white)
![Jellyfin](https://img.shields.io/badge/Jellyfin-00A4DC?style=for-the-badge&logo=jellyfin&logoColor=white)
![Navidrome](https://img.shields.io/badge/Navidrome-0084FF?style=for-the-badge&logo=musicbrainz&logoColor=white)
![Immich](https://img.shields.io/badge/Immich-4250AF?style=for-the-badge&logo=immich&logoColor=white)

<br/>

<!-- Live Infrastructure Scale Badges -->
![Cluster Nodes](https://img.shields.io/badge/Proxmox_Cluster-2_Nodos_·_20_LXCs-E57000?style=flat-square)
![SIEM Coverage](https://img.shields.io/badge/Wazuh_SIEM-21_Agentes_Activos-00A9E0?style=flat-square)
![Synthetic Checks](https://img.shields.io/badge/Uptime_Kuma-46_Servicios_·_100%25_Up-5CDD8B?style=flat-square)
![Metrics Endpoints](https://img.shields.io/badge/Prometheus-24%2B_Targets_Activos-E6522C?style=flat-square)
![Docker Fleet](https://img.shields.io/badge/Portainer-5_Entornos_Docker-13BEF9?style=flat-square)
![Reverse Proxy](https://img.shields.io/badge/NPM_Ingress-26_Hosts_TLS-F15833?style=flat-square)

</div>

---

## 🗺️ Arquitectura General del Clúster

> El archivo fuente editable de este diagrama se encuentra en [`/Servicios/Assets/homelab-architecture1.png`](/Servicios/Assets/homelab-architecture1.png), diseñado y exportado desde mi propia instancia self-hosted de **Excalidraw**.

![Arquitectura del Homelab](/Servicios/Assets/homelab-architecture1.png)

---

## ⚙️ Hardware, Almacenamiento por Tiers & Topología Física

| Rol | Hostname | Procesador | Memoria RAM | Almacenamiento por Tiers | Extras / Energía |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Nodo Principal (Compute & NAS)** | `frankdevlab` | AMD Ryzen 7 2700X (8C/16T) | 32 GB DDR4 3200 MHz | **Tier 1 (NVMe):** SO Proxmox + LXCs críticos (13 LXCs)<br/>**Tier 2 (SATA SSDs):** Stacks Docker, DBs y caché<br/>**Tier 3 (4× HDD):** Pool NAS multimedia y backups | AMD Radeon RX 9060 XT 16GB · PSU 750W 80+ Gold |
| **Nodo Secundario (SecOps & Edge)** | `frankbluelab` | Intel Core (Lenovo ThinkCentre) | 16 GB DDR3 | **SSD Local (`local-lvm`):** Wazuh SIEM, Edge Proxy y SSO (7 LXCs) | Operación 24/7 de bajo consumo para seguridad y acceso |
| **Core Routing, Firewall & VPN** | `mikrotik-hex` | MIPS 880 MHz (2C/4T) | 256 MB | NAND Flash | RouterOS 7 · Hardware Offloading · WireGuard nativo |
| **Protección Eléctrica** | `ups-lyonn` | — | — | — | Lyonn CTB-1200 · Apagado escalonado vía NUT (`5m` / `6m`) |

---

## 🧠 Architecture Decision Records (ADRs)

### ADR-01: Desacoplamiento de Nextcloud hacia una Suite Modular de Productividad
En lugar de mantener **Nextcloud** como un monolito pesado en PHP con alto consumo de memoria y latencia en WebDAV, se migró hacia una arquitectura desacoplada de servicios especializados por dominio funcional, logrando menor huella de RAM, mayor velocidad de respuesta e integración directa vía API REST con el asistente SRE del laboratorio:
- **Almacenamiento y Sincronización de Archivos (`Seafile`)**: Motor de alto rendimiento con deduplicación a nivel de bloques y sincronización diferencial (reemplazo completo de *Nextcloud Files*).
- **Calendarios y Contactos (`Radicale`)**: Servidor CalDAV/CardDAV minimalista integrado con dispositivos móviles y el widget de agenda en `Homepage` (reemplazo de *Nextcloud Calendar/Contacts*).
- **Gestión de Proyectos y Tareas (`Vikunja` + `Planka`)**: Reemplazo directo de *Nextcloud Tasks* y *Nextcloud Deck* mediante tableros Kanban reactivos y listas de tareas jerárquicas conectadas vía API a **Puck**.
- **Base de Conocimiento (`Memos`) & Gestión Documental (`Stirling-PDF`)**: Toma rápida de notas en Markdown (reemplazo de *Nextcloud Notes*) y suite local para OCR, unión, división y conversión de PDFs.

### ADR-02: Operaciones Asistidas por IA mediante FastAPI & FastMCP (`Puck + Hermes`)
Para evitar otorgar acceso directo de shell a modelos LLM locales, toda la interacción entre los agentes de IA y la infraestructura se canaliza a través de un middleware en **FastAPI (`agente_homelab.py`)** y un servidor puente construido con **FastMCP (`Hermes Agent`)**:
- **Aislamiento de Privilegios (Read-Only MCP Bridge)**: `Hermes` expone herramientas tipadas de solo lectura bajo el estándar **Model Context Protocol (MCP)**, permitiendo diagnosticar contenedores, métricas, logs y nodos sin capacidad de mutación destructiva.
- **Orquestación Operativa y Productividad**: Desde **Open WebUI**, `Puck` ejecuta *Function Calling* para consultar los **5 entornos de Portainer**, métricas de **Proxmox/Grafana/Prometheus**, gestionar tareas en **Vikunja**, tarjetas en **Planka**, notas en **Memos**, y despachar alertas hacia **ntfy** y **Discord**.
- **Memoria Persistente en SQLite**: Almacena contexto operativo, historial de incidencias y diagnósticos previos del clúster.

---

## 🧩 Catálogo Completo de Servicios

### 🏗️ Virtualización, Almacenamiento & Continuidad Eléctrica
| Servicio | Logo | Nodo | Despliegue | Puerto / Protocolo | Función en la Infraestructura |
| :--- | :---: | :--- | :--- | :--- | :--- |
| **Proxmox VE** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/proxmox.svg" width="24"/> | `frankdevlab` / `frankbluelab` | Bare-Metal | `TCP 8006` | Hipervisor Type-1 gestionando **20 contenedores LXC** aislados (13 en DevLab + 7 en BlueLab). |
| **Proxmox Backup Server** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/proxmox.svg" width="24"/> | `frankdevlab` | LXC / VM | `TCP 8007` | Copias de seguridad incrementales nocturnas con deduplicación, verificación de integridad y retención. |
| **Network UPS Tools (NUT)** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/linux.svg" width="24"/> | Ambos Nodos | Nativo (`systemd`) | `TCP 3493` | `frankdevlab` actúa como Master USB del UPS Lyonn; `frankbluelab` como Netclient con apagado escalonado y alertas `ntfy`. |

### 🛡️ Redes, Acceso Remoto & SecOps
| Servicio | Logo | Nodo | Despliegue | Puerto / Protocolo | Función en la Infraestructura |
| :--- | :---: | :--- | :--- | :--- | :--- |
| **MikroTik hEX S** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/mikrotik.svg" width="24"/> | Edge Router | RouterOS 7 | — | Enrutamiento troncal, firewall stateful, NAT y segmentación entre subredes de servicios y administración. |
| **WireGuard VPN** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/wireguard.svg" width="24"/> | Edge Router | RouterOS 7 | `UDP 51820` | Túneles VPN con reglas `forward` granulares por peer (acceso estricto a servicios multimedia con `drop` por defecto al resto de la LAN). |
| **Tailscale** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/tailscale.svg" width="24"/> | `frankdevlab` | LXC / Host | Mesh VPN | Subnet Router de respaldo para administración remota fuera de banda y acceso móvil seguro. |
| **Nginx Proxy Manager** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/nginx-proxy-manager.svg" width="24"/> | `frankbluelab` | LXC | `TCP 80/443` | Reverse proxy gestionando **26 proxy hosts** con terminación SSL/TLS automatizada y control de acceso. |
| **AdGuard Home** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/adguard-home.svg" width="24"/> | `frankdevlab` | LXC | `UDP/TCP 53` | Resolución Split-DNS interna (`*.homelab.local`) y bloqueo de rastreadores/telemetría a nivel de red. |
| **Wazuh SIEM** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/wazuh.svg" width="24"/> | `frankbluelab` | LXC Dedicado | `TCP 1514/1515` | Manager, Indexer y Dashboard con **22 agentes activos** (HIDS, File Integrity Monitoring y auditoría SSH/sudo). |
| **Authentik** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/authentik.svg" width="24"/> | `frankbluelab` | LXC / Docker | `TCP 9000/9443` | Proveedor de identidad (SSO / OAuth2 / OIDC) y protección ForwardAuth para paneles administrativos. |
| **Vaultwarden** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/vaultwarden.svg" width="24"/> | `frankdevlab` | LXC / Docker | `TCP 80` (Proxied) | Bóveda self-hosted de contraseñas, claves TOTP y secretos compatible con clientes Bitwarden. |

### 📊 Observabilidad & Monitoreo
| Servicio | Logo | Nodo | Despliegue | Puerto / Protocolo | Función en la Infraestructura |
| :--- | :---: | :--- | :--- | :--- | :--- |
| **Prometheus** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/prometheus.svg" width="24"/> | `frankdevlab` | LXC Docker | `TCP 9090` | Recolección de series temporales sobre **24+ endpoints activos** (`node_exporter`, `cAdvisor` y `nut_exporter`). |
| **Grafana** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/grafana.svg" width="24"/> | `frankdevlab` | LXC Docker | `TCP 3000` | Dashboards unificados de métricas de hardware, contenedores, almacenamiento SMART y autonomía de UPS. |
| **Loki + Promtail** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons@main/webp/loki.webp" width="24"/> | Flota Completa | Docker + Agentes | `TCP 3100` | Agregación centralizada de logs de `systemd-journal`, `/var/log/auth.log` y salidas de contenedores. |
| **cAdvisor** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/docker.svg" width="24"/> | `frankdevlab` | LXC Docker | `TCP 8080` | Telemetría granular de CPU, memoria, I/O y red por contenedor Docker. |
| **Uptime Kuma** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/uptime-kuma.svg" width="24"/> | `frankbluelab` | LXC | `TCP 3001` | Monitoreo sintético HTTP/TCP/ICMP sobre **46 endpoints** con disponibilidad sostenida del **100%** y alertas push. |

### 🤖 Automatización, IaC & AIOps (`Puck + Hermes FastMCP`)
| Servicio | Logo | Nodo | Despliegue | Puerto / Protocolo | Función en la Infraestructura |
| :--- | :---: | :--- | :--- | :--- | :--- |
| **OpenTofu** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/opentofu.svg" width="24"/> | `frankbluelab` (Runner) | LXC / Forgejo Actions | API Proxmox VE | Aprovisionamiento declarativo (Día 1) de VMs/LXCs con Cloud-Init, RBAC acotado e inventario dinámico para Ansible. |
| **Ansible + Semaphore UI** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/semaphore.svg" width="24"/> | `frankdevlab` | LXC | `TCP 3000` | Orquestación declarativa (Día 2) para hardening, despliegue masivo de agentes SIEM/monitoreo y mantenimiento Docker. |
| **Forgejo + Actions Runner** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/forgejo.svg" width="24"/> | `frankdevlab` / `frankbluelab` | LXC | `TCP 3000 / SSH 22` | Servidor Git self-hosted con runner propio (`debian-host`) que dispara pipelines CI/CD de OpenTofu y Ansible al hacer push. |
| **Portainer CE + Agents** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/portainer.svg" width="24"/> | Ambos Nodos | Docker | `TCP 9000 / 9001` | Plano de control centralizado administrando **5 entornos Docker** aislados mediante `portainer_agent` con TLS mutuo. |
| **Puck SRE (`agente_homelab`)** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons@main/webp/hermes-agent.webp" width="24"/> | `frankdevlab` | LXC Python | `TCP 8000` | Middleware FastAPI + SQLite integrado con Portainer (5 envs), Proxmox, Grafana, Vikunja, Planka, Memos y Desktop Control. |
| **Hermes MCP Bridge** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/python.svg" width="24"/> | `frankdevlab` | Python `FastMCP` | `stdio / SSE` | Servidor MCP de solo lectura que expone herramientas auditadas de telemetría y estado del clúster a agentes LLM. |
| **Ollama + Open WebUI** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/ollama.svg" width="24"/> | `frankdevlab` | LXC | `TCP 11434 / 8080` | Inferencia de modelos LLM locales conectados a las tools de Puck para diagnóstico asistido y gestión operativa. |
| **ntfy & Discord Webhooks** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/ntfy.svg" width="24"/> | `frankdevlab` | LXC Docker | `TCP 8085` | Pipeline dual de alertas en tiempo real para eventos críticos de UPS, Wazuh SIEM, Uptime Kuma y Puck. |

### ☁️ Productividad Modular & Herramientas (Reemplazo de Nextcloud)
| Servicio | Logo | Nodo | Despliegue | Puerto / Protocolo | Función en la Infraestructura |
| :--- | :---: | :--- | :--- | :--- | :--- |
| **Seafile** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/seafile.svg" width="24"/> | `frankdevlab` | LXC / Docker | `TCP 80` (Proxied) | Nube privada de archivos y sincronización diferencial de alto rendimiento (reemplazo de Nextcloud Files). |
| **Radicale** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/radicale.svg" width="24"/> | `frankdevlab` | LXC / Docker | `TCP 5232` | Servidor CalDAV y CardDAV ligero para sincronización de calendarios y contactos (reemplazo de Calendar/Contacts). |
| **Vikunja** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/vikunja.svg" width="24"/> | `frankdevlab` | LXC / Docker | `TCP 3456` | Gestor de tareas, recordatorios y seguimiento de proyectos (reemplazo de Nextcloud Tasks, integrado con Puck). |
| **Planka** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/planka.svg" width="24"/> | `frankdevlab` | LXC / Docker | `TCP 1337` | Tableros Kanban colaborativos en tiempo real (reemplazo de Nextcloud Deck, integrado con Puck). |
| **Memos** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons@main/webp/memos.webp" width="24"/> | `frankdevlab` | LXC / Docker | `TCP 5230` | Plataforma minimalista de notas rápidas y documentación en Markdown (reemplazo de Nextcloud Notes, integrado con Puck). |
| **Stirling-PDF** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/stirling-pdf.svg" width="24"/> | `frankdevlab` | LXC Docker | `TCP 8080` | Suite local para edición, OCR, firma, división y conversión de documentos PDF sin subir archivos a terceros. |
| **Excalidraw** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/excalidraw.svg" width="24"/> | `frankdevlab` | LXC Docker | `TCP 80` (Proxied) | Instancia self-hosted de pizarra colaborativa para diseño de topologías de red y diagramas de arquitectura. |

### 🎬 Multimedia, Automatización & Apps Propias
| Servicio | Logo | Nodo | Despliegue | Puerto / Protocolo | Función en la Infraestructura |
| :--- | :---: | :--- | :--- | :--- | :--- |
| **Homepage** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/homepage.svg" width="24"/> | `frankdevlab` | LXC Docker | `TCP 3000` | Portal unificado con tema Catppuccin y widgets en vivo (Proxmox, Portainer, Prometheus, Radicale, Immich, Jellyfin). |
| **Jellyfin** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/jellyfin.svg" width="24"/> | `frankdevlab` | LXC | `TCP 8096` | Servidor multimedia con aceleración por hardware y reproducción Direct Play. |
| **Navidrome** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/navidrome.svg" width="24"/> | `frankdevlab` | LXC Docker | `TCP 4533` | Streaming musical compatible con Subsonic (Amperfy / Feishin / Ultrasonic) y bibliotecas aisladas por usuario. |
| **Immich** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/immich.svg" width="24"/> | `frankdevlab` | LXC | `TCP 2283` | Respaldo automático de fotos y videos (+10.600 fotos / +370 GB) con búsqueda semántica local. |
| **Media Automation (*Arr)** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/sonarr.svg" width="24"/> | `frankdevlab` | LXC / Docker | Varios | Orquestación automatizada de catálogos, metadatos y subtítulos (**Sonarr, Radarr, Prowlarr, Bazarr**). |
| **Crafty Controller** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/minecraft.svg" width="24"/> | `frankdevlab` | LXC | `TCP 8443 / 25565` | Administración de servidores Minecraft Java con monitoreo de TPS y backups programados. |
| **NutriTrace & OpenGym** | <img src="https://cdn.jsdelivr.net/gh/selfhst/icons/svg/docker.svg" width="24"/> | `frankdevlab` | LXC Docker | `TCP 80` (Proxied) | Aplicaciones full-stack propias desplegadas en el homelab para seguimiento nutricional y rutinas de entrenamiento. |

---

## 🤖 Arquitectura AIOps & MCP Tools (`Hermes FastMCP` + `Puck SRE`)

Para evitar otorgar acceso directo de shell a modelos LLM locales, la interacción entre los agentes de IA y la infraestructura se divide en dos capas desacopladas con principio de mínimo privilegio:

```mermaid
flowchart LR
    UI["💬 Open WebUI / Cliente MCP"] --> LLM["🧠 Ollama Local LLM"]
    LLM <-->|"Model Context Protocol"| Hermes["🪽 Hermes FastMCP Bridge\n(Servicios/Hermes-MCP · Read-Only)"]
    LLM <-->|"Function Calling"| Puck["🤖 Puck SRE Middleware\n(Repo: Puck_Assistant · FastAPI + SQLite)"]

    Hermes -->|"GET / Read-Only Tokens"| Infra["🖥️ Portainer (5 Envs) · Prometheus · Proxmox VE"]
    Puck -->|"Orquestación & Productividad"| Ops["📋 Vikunja · Planka · Memos · Alertas ntfy/Discord"]
```

- **`Hermes MCP Bridge` ([`/Servicios/Hermes-MCP`](/Servicios/Hermes-MCP)):** Servidor **FastMCP** de **solo lectura** alojado en este repositorio que expone herramientas auditadas (`get_docker_fleet_status`, `get_proxmox_nodes_status`, `get_prometheus_targets_health`, `query_prometheus_metric`) mediante tokens de auditoría sin capacidad de mutación.
- **`Puck SRE Assistant` ([`francostefanodot06/Puck_Assistant`](https://github.com/francostefanodot06/Puck_Assistant)):** Proyecto independiente construido en **FastAPI + SQLite** que gestiona memoria operativa persistente, integración con tareas/Kanban/notas (**Vikunja**, **Planka**, **Memos**) y despacho de alertas en tiempo real.

- **Capacidades implementadas en el ecosistema Puck + Hermes**:
  - **Observabilidad Multi-Entorno (`Portainer API`)**: Descubre dinámicamente los **5 entornos Docker** del clúster para listar contenedores, estados de salud, imágenes y diagnósticos sin necesidad de SSH.
  - **Telemetría de Virtualización & Métricas**: Consulta recursos de nodos **Proxmox VE** (`frankdevlab` / `frankbluelab`), alertas activas de **Grafana**, series de **Prometheus** y salud **SMART** de discos.
  - **Productividad & Gestión Operativa**: Endpoints dedicados para crear/consultar tareas en **Vikunja**, tarjetas en tableros de **Planka** y notas rápidas en **Memos** directamente desde el chat.
  - **Puente MCP de Solo Lectura (`Hermes FastMCP`)**: Expone herramientas estructuradas y seguras para que clientes MCP auditen el estado del laboratorio sin permisos de escritura o destrucción.

---

## 📁 Estructura del Repositorio

```text
Homelab/
├── README.md                              # Documentación principal de la arquitectura del clúster
├── LICENSE                                # Licencia MIT
└── Servicios/
    ├── AdGuardHome/                       # Split-DNS interno y bloqueo perimetral a nivel de red
    ├── Ansible/                           # Playbooks IaC (aprovisionamiento, hardening, agentes) y Semaphore CI/CD
    ├── Assets/                            # Capturas sanitizadas de dashboards, topologías y servicios
    ├── Authentik/                         # Proveedor de identidad (IdP), SSO / OIDC y ForwardAuth
    ├── Docker/                            # Stacks contenerizados desplegados con Docker Compose
    │   ├── Excalidraw/                    # Pizarra colaborativa para diagramas de arquitectura
    │   ├── Openwebui/                     # Interfaz web para modelos LLM locales y Function Calling
    │   ├── SearXNG/                       # Metabuscador privado self-hosted
    │   ├── Stack de Monitoreo/            # Prometheus, Grafana, Loki/Promtail y cAdvisor
    │   ├── navidrome/                     # Servidor de streaming musical compatible con Subsonic
    │   ├── ntfy/                          # Servidor self-hosted de notificaciones push en tiempo real
    │   └── productivity-suite/            # Suite modular (Seafile, Vikunja, Planka, Memos, Radicale, Stirling-PDF)
    ├── Element-Synapse/                   # Mensajería privada self-hosted (Matrix Synapse + Element Web)
    ├── Forgejo/                           # Control de versiones Git self-hosted y runner CI/CD
    ├── Hermes-MCP/                        # Servidor puente FastMCP de solo lectura para telemetría
    ├── Homepage/                          # Portal unificado de servicios con widgets en vivo
    ├── Immich/                            # Respaldo y gestión multimedia de fotos y videos con ML local
    ├── Jellyfin/                          # Servidor multimedia con transcodificación por hardware
    ├── MikroTik/                          # Core routing RouterOS 7.25.1 y firewall stateful
    │   └── WireGuard/                     # Túneles VPN nativos con segmentación granular de peers
    ├── Nginx Proxy Manager/               # Reverse proxy TLS + protección activa CrowdSec IPS
    ├── Ollama/                            # Motor de inferencia local acelerado por GPU (AMD RX 9060 XT)
    ├── OpenTofu/                          # Aprovisionamiento declarativo (HCL), Cloud-Init e inventario dinámico para Ansible
    ├── PortainerCE/                       # Plano de control centralizado para los 5 entornos Docker
    ├── Proxmox/                           # Clúster multi-nodo (Homeking: frankdevlab + frankbluelab)
    │   ├── Tailscale/                     # Acceso remoto fuera de banda sobre tailnet privada
    │   └── UPS-NUT/                       # Gestión eléctrica Lyonn 1200VA y apagado escalonado (upssched)
    ├── UptimeKuma/                        # Monitoreo sintético de disponibilidad (46+ servicios)
    ├── VSCode-Continue/                   # Integración de asistencia local con LLM en IDE
    ├── VaultWarden/                       # Bóveda self-hosted de contraseñas y secretos (Bitwarden)
    └── Wazuh-SIEM/                        # Detección de intrusiones HIDS, FIM y auditoría (21 agentes)
```

---

## 📸 Vistas del Entorno

### Dashboard Principal (`Homepage` — Infraestructura, Observabilidad & Multimedia)
![Homepage Infraestructura](/Servicios/Assets/homepage-dashboard.png)

### Suite Modular de Productividad & Aplicaciones (`Seafile`, `Vikunja`, `Planka`, `Memos`, `Stirling-PDF`)
![Homepage Aplicaciones](/Servicios/Assets/homepage-apps.png)


---

## 🧭 Roadmap Técnico

- [ ] **Orquestación de Contenedores (`k3s`)**: Despliegue de un clúster ligero de Kubernetes para cargas stateless y prácticas de manifiestos/Helm.
- [ ] **Telemetría Física del Rack (`ESP32`)**: Sensores ambientales de temperatura/humedad integrados con Prometheus y pantalla física de estado del clúster.
- [ ] **Integración SSO Completa**: Unificación de toda la suite modular (`Seafile`, `Vikunja`, `Planka`, `Memos`, `Grafana`) detrás de **Authentik** (OIDC / ForwardAuth).
