# 🛡️ AdGuard Home — Split-DNS Interno y Filtrado Perimetral

Servidor DNS primario del homelab desplegado en un contenedor LXC dedicado (`113`) sobre el nodo **`frankbluelab`**, encargado de la resolución interna de servicios, el cifrado de consultas externas y el bloqueo de publicidad y telemetría a nivel de red.

## 📊 Métricas y Rendimiento en Producción

| Resumen de Protección (24h) | Estadísticas Generales y Latencia |
| :---: | :---: |
| ![Dashboard AdGuard Home](/Servicios/Assets/adguard1.png) | ![Estadísticas AdGuard Home](/Servicios/Assets/adguard2.png) |

---

## 🏗️ Arquitectura y Flujo de Resolución (`Split-DNS`)

El servidor DHCP del router **MikroTik hEX S** anuncia la IP interna de **AdGuard Home** como DNS primario para toda la LAN. Esto permite separar el tráfico interno del externo sin depender de *hairpin NAT*:

```mermaid
flowchart LR
    Client["💻 Clientes LAN / WireGuard"]
    AdGuard["🛡️ AdGuard Home (LXC 113 · frankbluelab)\nDNS Primario · Filtrado & Caché"]
    NPM["🔒 Nginx Proxy Manager (LXC 101)\nTerminación TLS"]
    Upstream["☁️ Resolvers Upstream Cifrados\nDoH / DoT + DNSSEC"]

    Client -->|"Consulta DNS (UDP/TCP 53)"| AdGuard
    AdGuard -->|"*.<INTERNAL_DOMAIN>\n(DNS Rewrite Local)"| NPM
    AdGuard -->|"Dominios Externos\n(Filtrados)"| Upstream
```

---

## ⚙️ Controles Implementados

- **Split-DNS (`DNS Rewrites`):** Todos los subdominios internos (`*.<INTERNAL_DOMAIN>`) resuelven directamente hacia la IP privada de **Nginx Proxy Manager**, manteniendo latencia sub-milisegundo en accesos locales y evitando que el tráfico interno salga hacia Internet.
- **DNS Cifrado & DNSSEC:** Las consultas hacia Internet se reenvían mediante **DNS-over-HTTPS (DoH)** / **DNS-over-TLS (DoT)** con validación **DNSSEC** activada para prevenir manipulación o *DNS spoofing*.
- **Bloqueo Perimetral sin Agentes:** Filtrado centralizado de rastreadores, telemetría y dominios maliciosos para todos los dispositivos de la red (~10.6% de bloqueo sostenido con `~22 ms` de tiempo promedio de respuesta).
- **Alta Disponibilidad de Borde:** Al residir en **`frankbluelab`** junto a Nginx Proxy Manager y Authentik, la resolución DNS de toda la red permanece operativa incluso durante mantenimientos o reinicios en `frankdevlab`.

---

## 🧪 Diagnóstico y Verificación

```bash
# Verificar estado del servicio en el contenedor LXC 113
systemctl status AdGuardHome --no-pager

# Probar resolución Split-DNS interna
dig @<ADGUARD_IP> grafana.<INTERNAL_DOMAIN> +short

# Probar resolución externa y validación DNSSEC
dig @<ADGUARD_IP> cloudflare.com +dnssec +short
```

---

## 🔒 Seguridad y Sanitización

El archivo de configuración activo (`AdGuardHome.yaml`) se mantiene fuera del repositorio público para no exponer hashes de contraseñas administrativas, reglas personalizadas de reescritura con dominios reales ni estadísticas de clientes internos.

```text
<ADGUARD_IP>
<INTERNAL_DOMAIN>
<NPM_INTERNAL_IP>
```

---

## 📌 Estado Actual

**Estado:** 🟢 Operativo

**AdGuard Home** gestiona la totalidad de las consultas DNS del homelab con caché optimizada, resolución Split-DNS hacia Nginx Proxy Manager y monitoreo continuo de disponibilidad desde **Uptime Kuma**.