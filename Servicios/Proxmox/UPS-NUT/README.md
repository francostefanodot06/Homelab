# 🔋 NUT — Network UPS Tools (Alta Disponibilidad Energética)

Sistema de gestión, monitorización eléctrica y apagado ordenado del clúster Proxmox VE mediante **Network UPS Tools (NUT)** conectado al UPS **Lyonn 1200VA**.

![Panel de Monitoreo NUT UPS](/Servicios/Assets/UPS-NUT.png)

## ⚡ Arquitectura Multi-Nodo (`Netserver` / `Netclient`)

La implementación corre de forma nativa sobre el hipervisor principal y coordina el apagado de ambos nodos del clúster ante cortes prolongados de suministro eléctrico:

- **Nodo Master (`frankdevlab` — `netserver`):** Conectado por USB al UPS, ejecuta el driver `nutdrv_qx`, el servidor `upsd` y el monitor `upsmon` con orquestación de eventos mediante [`upssched-cmd`](/Servicios/Proxmox/UPS-NUT/upssched-cmd).
- **Nodo Secundario (`frankbluelab` — `netclient`):** Consulta el estado del UPS por red interna mediante `upsmon` y recibe la orden de apagado preventivo antes que el nodo principal.
- **Telemetría (`nut_exporter`):** Contenedor Docker definido en [`docker-compose.yaml`](/Servicios/Proxmox/UPS-NUT/docker-compose.yaml) que expone métricas en el puerto `9199` hacia **Prometheus** y **Grafana**.
- **UPS:** Lyonn 1200VA (`offline / line interactive`) · **Protocolo:** `Voltronic-QS-Hex 0.10` · **Driver:** `nutdrv_qx` (`2.8.1`).

---

## ⏱️ Secuencia de Contingencia y Apagado Escalonado (`upssched`)

Ante una pérdida de alimentación de línea, `upsmon` dispara el script de eventos [`upssched-cmd`](/Servicios/Proxmox/UPS-NUT/upssched-cmd) (`NOTIFYCMD /usr/sbin/upssched`) siguiendo una ventana escalonada para proteger la integridad de los pools **ZFS**:

1. **Corte Detectado (`ONBATT` — `0s`):** Envío inmediato de alerta push con prioridad urgente vía **ntfy** hacia dispositivos móviles.
2. **Minuto 5 (`300s`):** Apagado remoto limpio del nodo secundario `frankbluelab` (SecOps & Edge).
3. **Minuto 6 (`360s`):** Apagado ordenado de los contenedores LXC, desmontaje seguro de ZFS y shutdown del nodo principal `frankdevlab`.
4. **Restauración (`ONLINE`):** Cancelación automática de los temporizadores pendientes y notificación de restablecimiento eléctrico.

---

## 🧩 Servicios de Systemd

| Componente | Servicio Systemd | Función | Estado |
| :--- | :--- | :--- | :---: |
| **Driver USB** | `nut-driver@lyonn.service` | Comunicación directa con el UPS vía `nutdrv_qx` (`Voltronic-QS-Hex`). | `active (running)` |
| **Servidor NUT** | `nut-server.service` (`upsd`) | Expone las variables eléctricas del dispositivo `lyonn` al monitor y al exporter. | `active (running)` |
| **Monitor & Eventos** | `nut-monitor.service` (`upsmon`) | Evalúa cambios de estado (`OL` / `ONBATT` / `LOWBATT`) y dispara `upssched`. | `active (running)` |

---

## 📊 Variables Monitorizadas y Observabilidad

Tanto `upsc lyonn` como el exporter de Prometheus (`nut_exporter` en puerto `9199`) recolectan en tiempo real las siguientes métricas:

| Variable NUT | Descripción | Uso en Observabilidad |
| :--- | :--- | :--- |
| `ups.status` | Estado operativo (`OL` = Online, `OB` = On Battery, `LB` = Low Battery) | Alertas críticas y disparador de `upssched` |
| `input.voltage` | Voltaje de línea entrante (V) | Detección de caídas o subtensión en red eléctrica |
| `output.voltage` | Voltaje de salida entregado al clúster (V) | Verificación de regulación AVR del UPS |
| `output.frequency` | Frecuencia de salida (Hz) | Estabilidad de suministro |
| `battery.voltage` | Voltaje del banco de baterías (V) | Estimación de salud y autonomía restante |
| `ups.load` | Porcentaje de carga conectada (%) | Control de capacidad sobre los nodos |
| `ups.beeper.status` | Estado de la alarma sonora | Auditoría de configuración del equipo |
| `ups.delay.shutdown` | Retardo de corte tras apagado del host | Sincronización de cierre de ZFS |

### Despliegue del Exporter (`docker-compose.yaml`)
Para exportar estas variables hacia **Prometheus** y visualizar históricos en **Grafana**:

```bash
# Definir NUT_EXPORTER_SERVER con la IP interna del nodo Master
docker compose up -d
```

---

## 🛠️ Diagnóstico y Comandos Útiles

```bash
# Consultar todas las variables eléctricas en tiempo real
upsc lyonn

# Verificar estado de los demonios en el nodo Master
systemctl status nut-driver@lyonn nut-server nut-monitor --no-pager

# Comprobar eventos recientes disparados por upssched
journalctl -u nut-monitor -n 30 --no-pager
```

---

## 🔐 Seguridad y Archivos de Configuración

Los archivos activos en `/etc/nut/` (`nut.conf`, `ups.conf`, `upsd.conf`, `upsd.users`, `upsmon.conf` y `upssched.conf`) se mantienen fuera del repositorio público para no exponer usuarios de monitorización, contraseñas de `upsd.users`, direcciones IP internas ni tokens de notificación de `ntfy`. En esta carpeta se incluyen plantillas sanitizadas ([`ups.conf`](/Servicios/Proxmox/UPS-NUT/ups.conf), [`upsmon.example.conf`](/Servicios/Proxmox/UPS-NUT/upsmon.example.conf) y [`upssched-cmd`](/Servicios/Proxmox/UPS-NUT/upssched-cmd)).

---

## 📚 Referencias

- [Network UPS Tools](https://networkupstools.org/)
- [NUT Documentation](https://networkupstools.org/docs/)
- [NUT Driver `nutdrv_qx`](https://networkupstools.org/docs/man/nutdrv_qx.html)

---

## 📌 Estado Actual

**Estado:** 🟢 Operativo en Producción

NUT opera en modo `netserver` sobre `frankdevlab` y `netclient` sobre `frankbluelab`, con apagado escalonado automatizado (`5m` / `6m`), notificaciones instantáneas vía **ntfy** y recolección histórica de métricas en **Prometheus + Grafana** mediante `nut_exporter`.