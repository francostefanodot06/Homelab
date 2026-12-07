# 💬 Element & Synapse — Mensajería Privada y Comunicaciones Matrix

Plataforma de mensajería instantánea self-hosted basada en el protocolo abierto **Matrix**, desplegada en un contenedor LXC dedicado (`116`) sobre el nodo **`frankbluelab`**. Combina **Synapse** como *homeserver* y **Element Web** como cliente ligero, eliminando la dependencia de servicios de mensajería propietarios para comunicaciones internas y notificaciones operativas.

---

## 🏗️ Arquitectura del Servicio

```mermaid
flowchart LR
    Clients["📱 Clientes Element\n(Web · Desktop · Móvil)"]
    NPM["🔒 Nginx Proxy Manager (LXC 101)\nTLS · /_matrix · /.well-known"]

    subgraph LXC116["LXC 116 · frankbluelab"]
        Element["🌐 Element Web\nInterfaz Cliente"]
        Synapse["⚙️ Matrix Synapse\nHomeserver & E2EE"]
        DB[("🗄️ Base de Datos & Media Store\nSalas · Eventos · Adjuntos")]
    end

    PBS["💾 Proxmox Backup Server\nSnapshots Incrementales"]

    Clients -->|"HTTPS (443)"| NPM
    NPM -->|"Frontend"| Element
    NPM -->|"/_matrix API"| Synapse
    Synapse --> DB
    DB -.->|"Backup Nocturno"| PBS
```

---

## 🧩 Componentes Desplegados

| Componente | Función | Detalles Técnicos |
| :--- | :--- | :--- |
| **Matrix Synapse** | Homeserver principal | Gestiona autenticación de usuarios, persistencia de mensajes, cifrado de extremo a extremo (E2EE) y salas privadas. |
| **Element Web** | Cliente web | Interfaz reactiva servida detrás de **Nginx Proxy Manager** vinculada por defecto al dominio interno del homeserver. |
| **Reverse Proxy & TLS** | Terminación HTTPS | Enrutamiento dedicado para rutas `/_matrix` y cabeceras de descubrimiento `/.well-known/matrix/client`. |

---

## 🔒 Seguridad y Hardening

- **Registro Público Deshabilitado:** La creación abierta de cuentas (`enable_registration: false`) está bloqueada; el alta de usuarios se realiza exclusivamente mediante CLI administrativa (`register_new_matrix_user`).
- **Cifrado de Extremo a Extremo (E2EE):** Habilitado por defecto en salas privadas mediante protocolo **Olm/Megolm**, asegurando que las claves de cifrado residan únicamente en los dispositivos cliente.
- **Modo Privado / Sin Federación Abierta:** Configurado para operación interna controlada detrás de **Nginx Proxy Manager** y acceso remoto cifrado vía **WireGuard VPN**.
- **Respaldo Automatizado:** Incluido dentro de la política de snapshots incrementales nocturnos hacia **Proxmox Backup Server (PBS)**.

---

## 🧪 Diagnóstico y Operación

```bash
# Verificar estado del homeserver Synapse en el LXC 116
systemctl status matrix-synapse --no-pager

# Comprobar respuesta de la API Matrix del servidor
curl -s http://localhost:8008/_matrix/client/versions | jq .

# Crear un nuevo usuario administrativo desde consola
register_new_matrix_user -c /etc/matrix-synapse/homeserver.yaml http://localhost:8008
```

---

## 🔐 Sanitización

Las claves de firma del servidor (`signing.key`), secretos de registro (`registration_shared_secret`), macaroon secrets y configuraciones `homeserver.yaml` se excluyen del repositorio público mediante `.gitignore`.

```text
<MATRIX_SERVER_NAME>
<SYNAPSE_INTERNAL_IP>
<REGISTRATION_SHARED_SECRET>
```

---

## 📌 Estado Actual

**Estado:** 🟢 Operativo

**Element** y **Synapse** operan de forma estable en el contenedor `116` de **`frankbluelab`**, con terminación TLS en **Nginx Proxy Manager**, monitoreo activo en **Uptime Kuma** y respaldo diario en **PBS**.