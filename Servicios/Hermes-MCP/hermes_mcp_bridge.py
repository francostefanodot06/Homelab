"""
Hermes MCP Server — Puente Model Context Protocol (FastMCP) de solo lectura.
Consulta directamente Portainer CE, Prometheus y Proxmox VE sin permisos de
escritura ni dependencia de servicios externos.
"""

import os
import httpx
from dotenv import load_dotenv
from mcp.server.fastmcp import FastMCP

load_dotenv()

PORTAINER_URL = os.getenv("PORTAINER_URL", "http://10.0.10.20:9000").rstrip("/")
PORTAINER_API_KEY = os.getenv("PORTAINER_API_KEY", "")

PROMETHEUS_URL = os.getenv("PROMETHEUS_URL", "http://10.0.10.21:9090").rstrip("/")

PROXMOX_URL = os.getenv("PROXMOX_URL", "https://10.0.10.10:8006").rstrip("/")
PROXMOX_TOKEN_ID = os.getenv("PROXMOX_TOKEN_ID", "")
PROXMOX_TOKEN_SECRET = os.getenv("PROXMOX_TOKEN_SECRET", "")

mcp = FastMCP("Hermes-Homelab-MCP")


@mcp.tool()
async def get_docker_fleet_status() -> dict:
    """Obtiene el estado de todos los contenedores en los entornos gestionados por Portainer."""
    headers = {"X-API-Key": PORTAINER_API_KEY}
    fleet: list[dict] = []

    async with httpx.AsyncClient(timeout=15.0, verify=False) as client:
        envs_resp = await client.get(f"{PORTAINER_URL}/api/endpoints", headers=headers)
        envs_resp.raise_for_status()
        endpoints = envs_resp.json()

        for env in endpoints:
            env_id = env["Id"]
            env_name = env["Name"]
            resp = await client.get(
                f"{PORTAINER_URL}/api/endpoints/{env_id}/docker/containers/json?all=1",
                headers=headers,
            )
            if resp.status_code != 200:
                continue
            for container in resp.json():
                fleet.append(
                    {
                        "environment": env_name,
                        "name": container.get("Names", ["unknown"])[0].lstrip("/"),
                        "image": container.get("Image"),
                        "state": container.get("State"),
                        "status": container.get("Status"),
                    }
                )

    return {
        "environments_count": len(endpoints),
        "total_containers": len(fleet),
        "containers": fleet,
    }


@mcp.tool()
async def get_proxmox_nodes_status() -> dict:
    """Consulta métricas básicas (CPU, RAM, uptime) de los nodos del clúster Proxmox VE."""
    headers = {"Authorization": f"PVEAPIToken={PROXMOX_TOKEN_ID}={PROXMOX_TOKEN_SECRET}"}

    async with httpx.AsyncClient(timeout=15.0, verify=False) as client:
        resp = await client.get(f"{PROXMOX_URL}/api2/json/nodes", headers=headers)
        resp.raise_for_status()
        nodes = resp.json().get("data", [])

    summary = [
        {
            "node": n.get("node"),
            "status": n.get("status"),
            "cpu_percent": round(n.get("cpu", 0) * 100, 2),
            "mem_used_gb": round(n.get("mem", 0) / (1024**3), 2),
            "mem_total_gb": round(n.get("maxmem", 0) / (1024**3), 2),
            "uptime_seconds": n.get("uptime"),
        }
        for n in nodes
    ]
    return {"nodes_count": len(summary), "nodes": summary}


@mcp.tool()
async def get_prometheus_targets_health() -> dict:
    """Verifica la salud de los targets scrapeados por Prometheus y las alertas activas."""
    async with httpx.AsyncClient(timeout=10.0) as client:
        targets_resp = await client.get(f"{PROMETHEUS_URL}/api/v1/targets")
        targets_resp.raise_for_status()
        active_targets = targets_resp.json().get("data", {}).get("activeTargets", [])

        alerts_resp = await client.get(f"{PROMETHEUS_URL}/api/v1/alerts")
        alerts_resp.raise_for_status()
        alerts = alerts_resp.json().get("data", {}).get("alerts", [])

    up_count = sum(1 for t in active_targets if t.get("health") == "up")
    down_targets = [
        {"job": t.get("labels", {}).get("job"), "instance": t.get("labels", {}).get("instance")}
        for t in active_targets
        if t.get("health") != "up"
    ]

    return {
        "targets_up": up_count,
        "targets_total": len(active_targets),
        "targets_down": down_targets,
        "active_alerts_count": len(alerts),
        "alerts": alerts,
    }


@mcp.tool()
async def query_prometheus_metric(promql: str) -> dict:
    """Ejecuta una consulta instantánea PromQL de solo lectura contra Prometheus."""
    async with httpx.AsyncClient(timeout=10.0) as client:
        resp = await client.get(f"{PROMETHEUS_URL}/api/v1/query", params={"query": promql})
        resp.raise_for_status()
        return resp.json().get("data", {})


if __name__ == "__main__":
    mcp.run()