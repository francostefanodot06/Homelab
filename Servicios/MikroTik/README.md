# 🌐 MikroTik hEX S — Core Routing, Firewall & Segmentación de Red

Router perimetral del homelab corriendo **MikroTik RouterOS `7.25.1`**, encargado del enrutamiento troncal, inspección stateful de paquetes, resolución DNS interna y acceso remoto cifrado.

---

## ⚙️ Especificaciones y Plataforma

- **Equipo:** MikroTik hEX S (Arquitectura MMIPS Dual-Core · Puertos Gigabit Ethernet + SFP)
- **Sistema Operativo:** MikroTik RouterOS `7.25.1`
- **Aceleración:** Hardware Offloading en bridge y FastTrack habilitado en firewall para rendimiento wire-speed en tráfico LAN

---

## 🏗️ Rol en la Arquitectura de Red

```mermaid
flowchart LR
    WAN["🌍 Proveedor ISP (WAN)"]
    Router["🌐 MikroTik hEX S\nRouterOS 7.25.1 · Firewall & NAT"]
    WG["🔐 Interfaz WireGuard\nTúnel VPN Remoto"]

    subgraph LAN["Red Interna del Homelab"]
        DNS["🛡️ AdGuard Home (113)\nSplit-DNS & Filtrado"]
        Edge["🔒 Nginx Proxy Manager (101)\nTerminación TLS"]
        Nodes["🖥️ Clúster Proxmox VE\nfrankdevlab · frankbluelab"]
    end

    WAN <--> Router
    WG <-->|"Firewall Forward Granular"| Router
    Router <--> LAN
    DNS -.->|"DHCP DNS Primario"| Router
```

### Funciones Principales
- **Enrutamiento y NAT Perimetral:** Gestión de salida a Internet, hairpin NAT controlado y aislamiento de puertos administrativos hacia la interfaz WAN.
- **Firewall Stateful:** Políticas explícitas de `input` y `forward` con bloqueo por defecto (`drop`) de tráfico no solicitado desde WAN y validación de estados (`established, related`).
- **Integración Split-DNS con AdGuard Home:** El servidor DHCP del router distribuye la IP interna del contenedor **AdGuard Home** como DNS primario de la red, permitiendo resolver dominios internos (`*.<INTERNAL_DOMAIN>`) directamente hacia **Nginx Proxy Manager** sin salir a Internet.
- **Acceso Remoto Nativo (`WireGuard`):** Terminación de túneles VPN directamente en el router con reglas granulares por perfil de usuario (documentado en [`WireGuard/`](/Servicios/MikroTik/WireGuard/README.md)).

---

## 📁 Estructura del Módulo

```text
Servicios/MikroTik/
├── README.md          # Arquitectura de routing, firewall y DHCP
└── WireGuard/
    └── README.md      # Configuración de túneles VPN y aislamiento de peers
```

---

## 🧪 Comandos de Diagnóstico (RouterOS CLI)

```routeros
# Verificar versión de RouterOS, carga de CPU y memoria disponible
/system resource print

# Inspeccionar interfaces físicas, bridges y estado de enlaces
/interface print stats
/interface bridge port print

# Auditar reglas activas del firewall (input y forward)
/ip firewall filter print stats

# Verificar concesiones DHCP y servidores DNS anunciados
/ip dhcp-server network print
/ip dhcp-server lease print
```

---

## 🔒 Seguridad y Privacidad

Para proteger la topología perimetral del laboratorio, este repositorio **no incluye** exports completos (`/export`), direcciones IP públicas o privadas reales, direcciones MAC, reglas de port-forwarding específicas ni credenciales de acceso por WinBox/SSH.

```text
<WAN_IP>
<LAN_GATEWAY_IP>
<LAN_SUBNET>
<ADGUARD_DNS_IP>
```

---

## 📚 Referencias

- [MikroTik RouterOS Documentation](https://help.mikrotik.com/docs/)
- [MikroTik Firewall & FastTrack](https://help.mikrotik.com/docs/display/ROS/Firewall)

---

## 📌 Estado Actual

**Estado:** 🟢 Operativo

El router **MikroTik hEX S** con **RouterOS `7.25.1`** gestiona todo el tráfico troncal del homelab, la distribución Split-DNS y el acceso remoto cifrado mediante WireGuard.