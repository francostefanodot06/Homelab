# ☁️ Suite Modular de Productividad & Gestión del Conocimiento

Ecosistema self-hosted de productividad personal, almacenamiento en nube privada y gestión operativa desplegado mediante **Docker Compose** sobre el nodo principal (`frankdevlab`).

Esta arquitectura reemplaza el enfoque monolítico tradicional (como **Nextcloud**) por una **suite de microservicios desacoplados**, donde cada dominio funcional opera con su propio motor de persistencia, límites de recursos y ciclo de actualización independiente.

---

## 🧠 Decisiones de Arquitectura (Desacoplamiento vs. Monolito)

| Criterio Técnico | Enfoque Monolítico (Nextcloud) | Suite Modular Adoptada |
| :--- | :--- | :--- |
| **Aislamiento de Fallos** | Una actualización fallida o bloqueo en PHP/DB afecta archivos, calendario y notas en simultáneo. | **Blast radius acotado:** cada servicio corre en su propio contenedor y red aislada; reiniciar un módulo no impacta al resto. |
| **Rendimiento & I/O** | Alto consumo base de RAM y latencia elevada en sincronización de miles de archivos pequeños. | **Seafile** realiza deduplicación a nivel de bloques en C/Python; **Radicale** consume `< 30 MB` de RAM. |
| **Persistencia Especializada** | Base de datos única sobrecargada conlocks concurrentes de múltiples plugins. | Motor adaptado a cada carga: **MariaDB 10.11** (Seafile), **PostgreSQL 16** (Planka) y **SQLite** embebido (Vikunja / Memos). |
| **Superficie de Ataque** | Amplia superficie por plugins de terceros y ejecución con privilegios estándar. | Contenedores minimalistas con `no-new-privileges`, sistemas de archivos `read_only` y `cap_drop: ALL` donde aplica. |

---

## 🏗️ Arquitectura y Flujo de Datos

```mermaid
flowchart TB
    Client["🌐 Cliente Web / Móvil / CalDAV\n(LAN Split-DNS · WireGuard VPN)"]
    Edge["🔒 Nginx Proxy Manager + Authentik\nTerminación TLS & Control de Acceso"]

    subgraph Suite["Docker Host · Productivity Suite"]
        Seafile["📁 Seafile\nCloud & Sync (:8082)"]
        Vikunja["✅ Vikunja\nTareas & Sprints (:3456)"]
        Planka["📋 Planka\nTableros Kanban (:1337)"]
        Memos["📝 Memos\nNotas & Runbooks (:5230)"]
        Radicale["📅 Radicale\nCalDAV / CardDAV (:5232)"]
        Stirling["📄 Stirling-PDF\nMotor Documental (:8084)"]
    end

    subgraph Storage["Persistencia & Respaldo"]
        MariaDB[("🗄️ MariaDB 10.11\nseafile_mysql")]
        Postgres[("🐘 PostgreSQL 16\nplanka_db")]
        Volumes[("💾 Volúmenes Locales & SQLite\nBloques · DBs · Configs")]
        PBS["🛡️ Proxmox Backup Server\nSnapshots Incrementales ZFS"]
    end

    Client --> Edge
    Edge --> Seafile & Vikunja & Planka & Memos & Radicale & Stirling

    Seafile --> MariaDB & Volumes
    Planka --> Postgres & Volumes
    Vikunja & Memos & Radicale --> Volumes
    MariaDB & Postgres & Volumes -.->|"Backup Nocturno"| PBS
```

---

## 🧩 Catálogo de Servicios del Stack

| Servicio | Dominio Funcional | Motor de Persistencia | Puerto Interno | Características Clave |
| :--- | :--- | :--- | :---: | :--- |
| **Seafile** | Almacenamiento & Sync | MariaDB 10.11 + Bloques | `8082` | Bibliotecas cifradas, sincronización diferencial por bloques y clientes multiplataforma. |
| **Vikunja** | Gestión de Tareas | SQLite (`vikunja.db`) | `3456` | Priorización, etiquetas, fechas límite e integración vía API REST para automatización. |
| **Planka** | Tableros Kanban | PostgreSQL 16 | `1337` | Gestión visual de proyectos e infraestructura por columnas (*Backlog → Terminado*). |
| **Memos** | Base de Conocimiento | SQLite + Markdown | `5230` | Micro-notas técnicas, bitácoras de estudio y etiquetado rápido (`#homelab`, `#aws`). |
| **Radicale** | Agenda & Contactos | Archivos planos (`read_only`) | `5232` | Servidor CalDAV/CardDAV endurecido con `cap_drop: ALL`, integrado en **Homepage**. |
| **Stirling-PDF** | Procesamiento PDF | Volúmenes efímeros | `8084` | OCR, unión, división, firma, sanitización de metadatos y conversión 100% local. |

> *Nota: La herramienta de diagramación colaborativa **Excalidraw** complementa esta suite desde su propio stack dedicado en [`Servicios/Docker/Excalidraw`](/Servicios/Docker/Excalidraw).*

---

## 🖼️ Vistas de los Servicios en Producción

### 📁 Nube Privada y Sincronización (`Seafile`)
![Interfaz de Seafile](/Servicios/Assets/seafile.png)

### ✅ Planificación Operativa (`Vikunja`) & Tableros Kanban (`Planka`)
| Gestión de Tareas (`Vikunja`) | Flujo Kanban de Infraestructura (`Planka`) |
| :---: | :---: |
| ![Tareas en Vikunja](/Servicios/Assets/vikunja.png) | ![Tablero Kanban en Planka](/Servicios/Assets/planka.png) |

### 📝 Bitácora Técnica (`Memos`) & Herramientas Documentales (`Stirling-PDF`)
| Notas y Etiquetado (`Memos`) | Suite Documental Local (`Stirling-PDF`) |
| :---: | :---: |
| ![Notas en Memos](/Servicios/Assets/memos.png) | ![Herramientas en Stirling-PDF](/Servicios/Assets/stirling.png) |

### 📅 Calendario y Contactos CalDAV (`Radicale`)
Integrado directamente en el dashboard principal (**Homepage**) para consulta inmediata de agenda:

![Widget CalDAV de Radicale](/Servicios/Assets/radicale.png)

---

## 🔒 Postura de Seguridad y Hardening

- **Cero Exposición Directa:** Ningún puerto de la suite se publica hacia Internet; todo el tráfico ingresa cifrado por HTTPS a través de **Nginx Proxy Manager** y resolución interna **Split-DNS** (`AdGuard Home`).
- **Principio de Mínimo Privilegio en Contenedores:**
  - `radicale` opera con sistema de archivos raíz en modo solo lectura (`read_only: true`), `no-new-privileges: true` y eliminación total de capabilities de Linux (`cap_drop: ALL`), reteniendo únicamente las mínimas para cambio de UID/GID en el volumen de datos.
- **Gestión de Secretos:** Las contraseñas de bases de datos, llaves JWT y `SECRET_KEY` se inyectan exclusivamente mediante variables de entorno (`.env` excluido en `.gitignore`), manteniendo [`docker-compose.yml`](/Servicios/Docker/productivity-suite/docker-compose.yml) y [`.env.example`](/Servicios/Docker/productivity-suite/.env.example) completamente sanitizados.

---

## 🚀 Despliegue y Operación

### 1. Inicialización del Entorno
```bash
cd Servicios/Docker/productivity-suite
cp .env.example .env
# Editar .env con credenciales seguras antes de levantar los contenedores
nano .env
```

### 2. Levantamiento y Verificación
```bash
docker compose up -d
docker compose ps
```

### 3. Mantenimiento y Respaldos
- **Actualizaciones:** Gestionadas de forma automatizada mediante el pipeline efímero de Watchtower en Ansible Semaphore ([`docker-update.yml`](/Servicios/Ansible/Playbooks/docker-update.yml)).
- **Backups:** Los volúmenes persistentes (`seafile_mysql`, `seafile_data`, `planka_db`, `vikunja_db`, `memos_data`, `radicale_data`) forman parte de la política de respaldo incremental nocturno hacia **Proxmox Backup Server (PBS)**.