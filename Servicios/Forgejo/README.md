# 🦊 Forgejo — Control de Versiones Self-Hosted & Fuente de Verdad GitOps

Servidor Git ligero y autoalojado desplegado en un contenedor LXC dedicado (`110`) sobre el nodo **`frankdevlab`**. Centraliza el código fuente de proyectos propios, manifiestos de infraestructura y playbooks de automatización, actuando como origen sincronizado para los pipelines de **Ansible Semaphore**.

---

## 🏗️ Rol en el Flujo DevOps / GitOps

```mermaid
flowchart LR
    Dev["💻 Estación de Trabajo\n(Push vía SSH / HTTPS)"]
    
    subgraph LXC110["LXC 110 · frankdevlab"]
        Forgejo["🦊 Forgejo Server\nRepositorios · Issues · Webhooks"]
        RepoData[("🗄️ Repositorios Git & SQLite\n/var/lib/forgejo")]
    end

    Semaphore["⚙️ Ansible Semaphore (LXC 301)\nMotor CI/CD"]
    Cluster["🖥️ Clúster Proxmox VE\nfrankdevlab & frankbluelab"]
    PBS["💾 Proxmox Backup Server\nSnapshots Incrementales"]

    Dev -->|"git push"| Forgejo
    Forgejo <--> RepoData
    Semaphore -->|"Pull Automático de Playbooks"| Forgejo
    Semaphore -->|"Despliegue & Hardening"| Cluster
    RepoData -.->|"Backup Nocturno"| PBS
```

---

## 📌 Especificaciones del Despliegue

- **Nodo:** `frankdevlab` | **LXC ID:** `110` | **Hostname:** `forgejo`
- **Arquitectura:** Binario nativo en Go de bajo consumo de memoria (`~120 MB RAM` en operación).
- **Acceso Web:** Expuesto internamente vía HTTPS detrás de **Nginx Proxy Manager** (`git.<DOMAIN>`).
- **Acceso Git:** Autenticación por llaves públicas SSH (`Ed25519`) y tokens de acceso personal (PAT) de alcance acotado para integraciones CI/CD.

---

## ⚙️ Integraciones Principales

- **Origen de Infraestructura como Código (IaC):** Aloja los repositorios internos de configuración y playbooks de Ansible consumidos directamente por **Semaphore UI** (`LXC 301`) al ejecutar plantillas de aprovisionamiento y mantenimiento.
- **Integración con Dashboard (`Homepage`):** Exposición de métricas en tiempo real (repositorios activos, issues y pull requests) mediante widget API en el panel principal del laboratorio.
- **Monitoreo y Respaldo:** Verificación continua de disponibilidad HTTP desde **Uptime Kuma** (`LXC 105`), auditoría de seguridad con agente **Wazuh SIEM** y respaldo diario hacia **Proxmox Backup Server**.

---

## 🔒 Seguridad y Hardening

- **Registro Público Deshabilitado:** `DISABLE_REGISTRATION = true` en `app.ini`; solo cuentas administrativas pre-provisionadas tienen acceso al servidor.
- **Aislamiento de Red:** Sin exposición directa a Internet; accesible únicamente desde la red local con Split-DNS o a través de túneles cifrados **WireGuard VPN**.
- **Credenciales de Solo Lectura para CI/CD:** **Semaphore** utiliza llaves de despliegue (*Deploy Keys*) de solo lectura para clonar los playbooks sin permisos de escritura sobre los repositorios.

---

## 🧪 Diagnóstico y Operación

```bash
# Comprobar estado del servicio en el contenedor LXC 110
systemctl status forgejo --no-pager

# Verificar versión instalada y rutas de configuración
forgejo --version

# Auditar logs de actividad y accesos Git
journalctl -u forgejo -n 50 --no-pager
```

---

## 🔐 Sanitización

El archivo de configuración activo (`/etc/forgejo/app.ini`), secretos internos (`SECRET_KEY`, `INTERNAL_TOKEN`), llaves SSH y tokens de integración se mantienen fuera del repositorio público.

```text
<FORGEJO_LOCAL_IP>
<DOMAIN>
<FORGEJO_API_TOKEN>
```

---

## 📌 Estado Actual

**Estado:** 🟢 Operativo

**Forgejo** funciona como plataforma central de control de versiones del homelab, sincronizada con **Ansible Semaphore** para la ejecución automatizada de tareas sobre todo el clúster.