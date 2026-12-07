# 🔐 WireGuard VPN — Acceso Remoto Cifrado y Segmentación de Peers

Implementación nativa de **WireGuard** a nivel de kernel sobre **MikroTik RouterOS `7.25.1`**, permitiendo acceso remoto cifrado y de baja latencia al homelab sin exponer paneles administrativos ni servicios internos directamente a Internet.

---

## 🛡️ Arquitectura de Seguridad y Principio de Mínimo Privilegio

En lugar de otorgar acceso plano a toda la red local a cualquier cliente conectado por VPN, cada peer recibe una IP estática dentro de la subred del túnel (`<WG_SUBNET>`) y es filtrado mediante reglas explícitas en la cadena `forward` del firewall de MikroTik:

```mermaid
flowchart LR
    Admin["💻 Peer Administrador\n(Laptop / Móvil Propio)"]
    Family["📱 Peers Familiares / Invitados\n(Streaming Multimedia)"]

    WG["🔐 Interfaz WireGuard\nMikroTik RouterOS 7.25.1"]

    subgraph LAN["Segmentos Internos del Homelab"]
        Mgmt["🖥️ Gestión & Infraestructura\nProxmox · SSH · Monitoring · Suite"]
        Media["🎬 Servicios Multimedia\nJellyfin · Navidrome"]
    end

    Admin -->|"Túnel Cifrado"| WG
    Family -->|"Túnel Cifrado"| WG

    WG -->|"Allow Total"| Mgmt
    WG -->|"Allow Solo IP/Puertos Media"| Media
    WG -.->|"DROP Explícito (Resto de LAN)"| Mgmt
```

### Perfiles de Acceso Configurados
1. **Perfil Administrador:**
   - Acceso completo hacia los hipervisores (`frankdevlab` y `frankbluelab`), consolas de gestión, stack de observabilidad y suite de productividad.
2. **Perfil Multimedia (Peers Familiares):**
   - **Lista Blanca Estricta (`accept`):** Tráfico permitido únicamente hacia las direcciones IP y puertos específicos de **Jellyfin** y **Navidrome**.
   - **Bloqueo por Defecto (`drop`):** Regla de rechazo explícito inmediatamente posterior que impide alcanzar cualquier otro host, contenedor o interfaz administrativa de la red local.

---

## 🔄 Redundancia de Acceso Remoto

WireGuard en **MikroTik** actúa como el canal principal de acceso remoto de alto rendimiento para toda la red, complementado por **Tailscale** ([`Servicios/Proxmox/Tailscale`](/Servicios/Proxmox/Tailscale/README.md)) como plano de administración secundario fuera de banda sobre los hipervisores.

---

## 🧪 Diagnóstico y Verificación (RouterOS CLI)

```routeros
# Comprobar estado de la interfaz WireGuard y puerto de escucha
/interface wireguard print

# Verificar peers autorizados, llaves públicas y último handshake
/interface wireguard peers print detail

# Auditar contadores de paquetes en las reglas de aislamiento VPN
/ip firewall filter print stats where chain=forward
```

---

## 🔒 Seguridad y Sanitización

Por seguridad criptográfica y operativa, este repositorio **nunca publica**:
- Claves privadas (`PrivateKey`) ni claves públicas (`PublicKey`) de la interfaz o los peers.
- Claves precompartidas (`PresharedKey`).
- Endpoints públicos, dominios DDNS ni números de puerto personalizados.
- Direcciones IP reales asignadas a cada peer.

Placeholders estándar utilizados en ejemplos:

```text
<WG_INTERFACE_NAME>
<WG_LISTEN_PORT>
<WG_SUBNET>
<WG_PEER_IP>
<PUBLIC_ENDPOINT>
```

---

## 📚 Referencias

- [WireGuard Protocol](https://www.wireguard.com/)
- [MikroTik RouterOS WireGuard Documentation](https://help.mikrotik.com/docs/display/ROS/WireGuard)

---

## 📌 Estado Actual

**Estado:** 🟢 Operativo

Los túneles **WireGuard** operan de forma nativa sobre **RouterOS `7.25.1`** con segmentación activa por firewall (`forward`), aislamiento estricto para clientes multimedia y conectividad remota estable desde dispositivos móviles y estaciones de trabajo.