# 🌐 Nginx Proxy Manager (NPM) & CrowdSec — Reverse Proxy, TLS y Defensa Activa

Capa de borde perimetral desplegada en un contenedor LXC dedicado (`101`) sobre el nodo **`frankbluelab`**. Combina **Nginx Proxy Manager** para el enrutamiento inverso y terminación TLS con **CrowdSec** como motor IPS/IDS colaborativo para bloquear escaneos, ataques de fuerza bruta y explotación web en tiempo real.

---

## 🏗️ Arquitectura de Borde e Inspección de Tráfico

```mermaid
flowchart LR
    Client["🌐 Cliente (LAN / WireGuard / Externo)"]
    
    subgraph LXC101["LXC 101 · frankbluelab (Edge Security)"]
        NPM["🔀 Nginx Proxy Manager\nOpenResty · Puertos 80 / 443"]
        Bouncer["🛡️ CrowdSec Nginx Bouncer\nBloqueo en Capa HTTP"]
        Engine["🧠 CrowdSec Security Engine\nAnálisis de Logs + CAPI Threat Intel"]
    end

    Auth["🔐 Authentik SSO (LXC 111)\nForwardAuth / OIDC"]
    Backends["🖥️ Servicios Internos\nfrankdevlab & frankbluelab"]

    Client -->|"HTTPS (443)"| NPM
    NPM <-->|"Consulta Decisión IP"| Bouncer
    NPM -.->|"Logs de Acceso / Error"| Engine
    Engine -->|"Baneo Dinámico"| Bouncer
    NPM -->|"Verificación de Sesión"| Auth
    NPM -->|"Proxy Pass Interno"| Backends
```

---

## 📌 Datos del Contenedor y Puertos

- **Nodo:** `frankbluelab` | **LXC ID:** `101` | **Hostname:** `nginxproxymanager`
- **Tipo:** Unprivileged LXC (Debian)
- **Interfaz Administrativa:** `http://<NPM_LOCAL_IP>:81` (accesible únicamente desde LAN / VPN)
- **Tráfico Proxy:** `80/TCP` (redirección forzada a HTTPS) y `443/TCP` (TLS 1.2 / 1.3)

---

## 🛡️ Protección Activa con CrowdSec (IPS/IDS)

Para endurecer el reverse proxy frente a bots, escáneres de vulnerabilidades y ataques HTTP, el contenedor integra **CrowdSec** operando directamente sobre los registros de NPM:

- **Análisis Comportamental de Logs:** El agente de CrowdSec ingesta en tiempo real los logs de acceso y error de cada *Proxy Host* (`/data/logs/proxy-host-*_access.log`), aplicando colecciones específicas para Nginx/OpenResty, detección de *path traversal*, *SQLi/XSS* y abuso de endpoints.
- **CrowdSec Nginx Bouncer (`crowdsec-nginx-bouncer`):** Intercepta las peticiones entrantes a nivel de Nginx y rechaza con `HTTP 403 Forbidden` cualquier IP marcada localmente o reportada por la red global de inteligencia de amenazas (**CAPI**).
- **Integración con Identidad:** Los servicios críticos de administración se protegen adicionalmente mediante **Authentik SSO** (`ForwardAuth`), exigiendo autenticación multifactor antes de alcanzar el backend.

### Comandos de Auditoría CrowdSec
```bash
# Listar IPs bloqueadas actualmente (decisiones locales y CAPI)
cscli decisions list

# Consultar alertas recientes disparadas por patrones HTTP
cscli alerts list

# Verificar métricas de lectura de logs y peticiones bloqueadas por el bouncer
cscli metrics
```

---

## 🔒 Certificados SSL/TLS y Split-DNS

- **Validación DNS-01 (`DNS Challenge`):** Emisión y renovación automática de certificados **Let's Encrypt** (individuales y wildcard `*.<DOMAIN>`) sin necesidad de exponer el puerto `80` hacia Internet.
- **Resolución Interna (`Split-DNS`):** En conjunto con **AdGuard Home** (`LXC 113`), los clientes dentro de la LAN y WireGuard resuelven `*.<DOMAIN>` directamente hacia `<NPM_LOCAL_IP>`, manteniendo todo el tráfico cifrado con certificados válidos dentro de la red local.

---

## 📋 Ejemplo de Mapeo de Servicios

| Subdominio | Destino Interno | Puerto | Seguridad Aplicada |
| :--- | :--- | :---: | :--- |
| `grafana.<DOMAIN>` | `<OBSERVABILITY_IP>` | `3000` | TLS + CrowdSec + Authentik SSO |
| `vault.<DOMAIN>` | `<VAULTWARDEN_IP>` | `80` | TLS + CrowdSec + Rate Limiting |
| `cloud.<DOMAIN>` | `<DOCKER_HOST_IP>` | `8082` | TLS + CrowdSec (Seafile) |
| `navidrome.<DOMAIN>` | `<DOCKER_HOST_IP>` | `4533` | TLS + CrowdSec |
| `ai.<DOMAIN>` | `<DOCKER_HOST_IP>` | `3000` | TLS + CrowdSec + Authentik SSO |

---

## 🔄 Mantenimiento y Respaldo

- **Persistencia:** Configuraciones de hosts, base de datos SQLite (`/data`), certificados (`/etc/letsencrypt`) y base local de decisiones de CrowdSec (`/var/lib/crowdsec/data`).
- **Backups:** Respaldado diariamente de forma incremental hacia **Proxmox Backup Server (PBS)**.

---

## 🔐 Sanitización

Las credenciales del proveedor DNS para el *DNS Challenge*, claves de inscripción de CrowdSec (`LAPI` / `CAPI`), dominios reales y direcciones IP internas se mantienen excluidas del repositorio mediante placeholders estándar (`<NPM_LOCAL_IP>`, `<DOMAIN>`, `<DNS_API_TOKEN>`).