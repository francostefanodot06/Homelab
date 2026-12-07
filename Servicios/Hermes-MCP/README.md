# 🪽 Hermes MCP — Servidor de Telemetría y Diagnóstico vía Model Context Protocol

Servidor **MCP (`FastMCP`)** desacoplado que expone herramientas de **solo lectura** para que clientes compatibles con **Model Context Protocol** (Open WebUI, Claude Code, agentes locales sobre Ollama) puedan consultar en tiempo real el estado de la infraestructura del clúster.

## 🛡️ Arquitectura y Principio de Mínimo Privilegio
* **Conexión Directa y Read-Only:** Hermes consulta únicamente endpoints `GET` de las APIs internas de **Portainer CE**, **Prometheus** y **Proxmox VE** mediante tokens con permisos de auditoría (`PVEAuditor` / Read-Only).
* **Sin Ejecución de Shell ni Mutaciones:** No expone herramientas de escritura, reinicio de servicios ni acceso SSH directo sobre los nodos.
* **Desacoplado de Aplicaciones Externas:** Funciona de forma autónoma como capa de observabilidad conversacional dentro del homelab.

## 🧰 Herramientas MCP Expuestas (`@mcp.tool`)
| Tool | Origen de Datos | Función |
| :--- | :--- | :--- |
| `get_docker_fleet_status` | Portainer CE API | Lista el estado de todos los contenedores a través de los 5 entornos Docker del clúster. |
| `get_proxmox_nodes_status` | Proxmox VE API (`PVEAuditor`) | Consulta uso de CPU, memoria RAM y uptime de `frankdevlab` y `frankbluelab`. |
| `get_prometheus_targets_health` | Prometheus API | Verifica cuántos targets están `up` / `down` y lista alertas activas. |
| `query_prometheus_metric` | Prometheus Instant Query API | Ejecuta consultas PromQL de solo lectura (carga del UPS, temperatura, uso de disco). |

## 🚀 Despliegue
```bash
cp .env.example .env
pip install -r requirements.txt
python hermes_mcp_bridge.py
```