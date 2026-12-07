# 🖥️ Proxmox VE — Clúster de Virtualización Multi-Nodo (`Homeking`)

**Proxmox VE** es la plataforma de virtualización Type-1 utilizada como base del homelab. La infraestructura opera como un clúster de dos nodos bare-metal (**`frankdevlab`** y **`frankbluelab`**) bajo el datacenter **`Homeking`**, ejecutando **20 contenedores LXC activos** y servicios aislados por dominio funcional para facilitar su administración, escalabilidad y recuperación ante fallos.

---

## 🏗️ Arquitectura y Distribución de Cargas

El clúster separa las cargas pesadas de cómputo, almacenamiento e IA de los servicios críticos de borde, identidad y seguridad:

```mermaid
flowchart TB
    subgraph Datacenter["Datacenter Proxmox VE · Homeking"]
        subgraph DevLab["🖥️ frankdevlab (Compute · Storage · AI · Media)"]
            DL_Infra["Docker Core (100) · Monitoring (106)\nPBS (117) · Forgejo (110) · Ansible (301)"]
            DL_Apps["Immich (102) · Jellyfin (104) · Stirling-PDF (108)\nOpenGym (109) · Crafty (107)"]
            DL_AI["Hermes MCP (114) · Puck SRE (202) · APIs (410)"]
        end

        subgraph BlueLab["🛡️ frankbluelab (Edge · Identity · SecOps)"]
            BL_Edge["Nginx Proxy Manager (101) · AdGuard DNS (113)"]
            BL_Sec["Authentik SSO (111) · Vaultwarden (103)\nWazuh SIEM (112)"]
            BL_Ops["Uptime Kuma (105) · Element / Synapse (116)"]
        end
    end

    PBS[("💾 Datastore PBS-ZFS\nBackups Incrementales")]

    DevLab <-->|"Cluster Corosync / Red LAN"| BlueLab
    DevLab -.->|"Snapshots Nocturnos"| PBS
    BlueLab -.->|"Snapshots Nocturnos"| PBS
```

---

## ⚙️ Hardware de los Nodos

### Nodo Principal: `frankdevlab` (Cómputo, Almacenamiento e Inferencia)
| Componente | Especificación |
| :--- | :--- |
| **CPU** | AMD Ryzen 7 2700X (8 núcleos / 16 hilos) |
| **Memoria RAM** | 32 GB DDR4 3200 MHz |
| **GPU Dedicada** | AMD Radeon RX 9060 XT 16 GB |
| **Almacenamiento Tier 1** | SSD NVMe (~480 GB) — Sistema Proxmox VE y contenedores críticos |
| **Almacenamiento Tier 2** | SSDs SATA (~240 GB + ~480 GB) — Cargas Docker y bases de datos |
| **Almacenamiento Tier 3** | Arreglo de discos HDD — Pool NAS y almacenamiento masivo ZFS |
| **Virtualización** | AMD-V / SVM |

### Nodo Secundario: `frankbluelab` (Borde, Identidad y SecOps)
| Componente | Especificación |
| :--- | :--- |
| **Plataforma** | Lenovo ThinkCentre (Arquitectura x86_64 de bajo consumo) |
| **Memoria RAM** | 16 GB DDR4 |
| **Almacenamiento** | SSD Local (`local-lvm`) — Contenedores LXC de red y seguridad |
| **Rol Principal** | Aislamiento del plano de control perimetral (DNS, Reverse Proxy, SSO, SIEM y Monitoreo) para mantener la conectividad incluso durante mantenimientos en `frankdevlab` |

---

## 🧠 Plataforma Base y Kernel

- **Versión:** Proxmox VE `9.2` (`Proxmox Manager 9.2.5`)
- **Kernel Linux:** `7.0.x-pve`
- **Tecnologías Core:** `LXC` (contenedores sin privilegios), `QEMU/KVM`, `ZFS`, `LVM-Thin`, `ifupdown2` y `Proxmox Firewall`

La versión exacta del entorno puede verificarse en cada nodo mediante:

```bash
pveversion
pveversion --verbose
```

---

## 🖥️ Inventario de Contenedores LXC por Nodo

Se prioriza el uso de **contenedores LXC (`unprivileged`)** por su bajo overhead de memoria, arranque en segundos y administración declarativa mediante **Ansible + Semaphore**:

### 🔹 `frankbluelab` (7 Contenedores Activos — Edge & SecOps)
- **`nginxproxymanager` (101):** Reverse proxy con terminación TLS y gestión automática de certificados.
- **`vaultwarden` (103):** Gestor de credenciales self-hosted.
- **`uptimekuma` (105):** Monitoreo sintético de disponibilidad sobre 46+ endpoints.
- **`authentik` (111):** Proveedor de identidad (IdP), SSO y ForwardAuth.
- **`wazuh` (112):** Servidor central Wazuh SIEM (Manager, Indexer y Dashboard).
- **`adguard` (113):** Split-DNS interno y filtrado perimetral de red.
- **`elementsynapse` (116):** Servidor federado Matrix (Synapse) y cliente web Element.

### 🔹 `frankdevlab` (13 Contenedores Activos — Compute, Storage & AIOps)
- **`debian-docker` (100):** Host Docker principal (Suite Modular de Productividad, Stack `*arr`, Navidrome, ntfy, Excalidraw).
- **`immich` (102):** Gestión y respaldo multimedia de fotografías y videos con aceleración por hardware.
- **`jellyfin` (104):** Servidor de streaming multimedia con transcodificación por hardware.
- **`monitoring-stack` (106):** Stack central de observabilidad (Prometheus, Grafana, Loki, cAdvisor y `nut_exporter`).
- **`crafty-controller` (107):** Orquestación de servidores dedicados de Minecraft.
- **`stirling-pdf` (108):** Procesamiento documental y herramientas PDF locales.
- **`opengym` (109):** Aplicación propia de seguimiento de rutinas y entrenamiento.
- **`forgejo` (110):** Repositorios Git self-hosted sincronizados con Semaphore CI/CD.
- **`hermesagent` (114):** Servidor puente Model Context Protocol (`FastMCP`) de solo lectura.
- **`proxmox-backup-server` (117):** Servidor de respaldos incrementales y deduplicación sobre datastore ZFS.
- **`PuckProject` (202):** Backend SRE (`FastAPI` + `SQLite`) para operación asistida del homelab.
- **`Ansible` (301):** Nodo ejecutor de playbooks y automatización CI/CD con Semaphore.
- **`servicio-api` (410):** Servicios auxiliares y endpoints internos.

*(Los entornos de prueba y servicios monolíticos retirados como `nextcloud` se mantienen apagados/archivados tras completar la migración hacia la suite modular).*

---

## 🎮 Aceleración por Hardware (`AMD Radeon RX 9060 XT 16 GB`)

El nodo `frankdevlab` incorpora una GPU **AMD Radeon RX 9060 XT (16 GB VRAM)** destinada a:
- **Inferencia Local de Modelos LLM:** Ejecución acelerada mediante **Ollama** para asistencia técnica sin dependencia de APIs externas.
- **Transcodificación Multimedia & ML:** Aceleración de streams de video en **Jellyfin** y reconocimiento facial/indexación semántica en **Immich**.

---

## 📁 Módulos Relacionados

La configuración del clúster se complementa con submódulos desacoplados:

```text
Servicios/Proxmox/
├── README.md        # Documentación general del clúster Homeking
├── Tailscale/       # Acceso remoto fuera de banda sobre tailnet privada
└── UPS-NUT/         # Protección eléctrica Lyonn 1200VA y apagado escalonado
```

---

## 🧪 Diagnóstico Rápido en Nodo

```bash
# Estado del clúster y quórum multi-nodo
pvecm status

# Listado de contenedores LXC y consumo de recursos
pct list

# Estado de pools ZFS y almacenamiento local
zpool status
lsblk
df -h

# Interfaces de red y bridges virtuales
ip -br addr
ip -br link
```

---

## 🔒 Seguridad y Privacidad

Por motivos de seguridad operativa, este repositorio **no publica** direcciones IP reales, direcciones MAC, hostnames internos sensibles, tokens de API de Proxmox ni claves de clúster. Cuando se documentan ejemplos de configuración se utilizan placeholders explícitos:

```text
<PROXMOX_NODE_IP>
<PVE_API_TOKEN>
<LAN_SUBNET>
<TAILSCALE_IP>
```

---

## 📚 Referencias

- [Proxmox Virtual Environment](https://www.proxmox.com/en/proxmox-ve)
- [Proxmox VE Administration Guide](https://pve.proxmox.com/pve-docs/)
- [OpenZFS Documentation](https://openzfs.github.io/openzfs-docs/)

---

## 📌 Estado Actual

**Estado:** 🟢 Operativo en Producción

El clúster **`Homeking`** (`frankdevlab` + `frankbluelab`) opera con 20 contenedores LXC activos, respaldos incrementales automatizados hacia **Proxmox Backup Server** y monitoreo continuo en **Prometheus**, **Grafana** y **Uptime Kuma**.