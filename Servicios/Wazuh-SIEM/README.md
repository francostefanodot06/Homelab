# 🛡️ Wazuh SIEM — Monitoreo de Seguridad, FIM y Detección de Intrusiones

Despliegue centralizado de **Wazuh SIEM 4.x** (Manager, Indexer y Dashboard) en un contenedor LXC dedicado sobre el nodo `frankbluelab`, recolectando telemetría de seguridad en tiempo real sobre toda la flota Linux del clúster (**21 agentes registrados**).

![Panel de Wazuh SIEM](/Servicios/Assets/wazuh-siem.png)

## 🔍 Controles de Seguridad Implementados
* **Host-based Intrusion Detection (HIDS):** Correlación en tiempo real de eventos de autenticación, intentos de fuerza bruta SSH y escalada de privilegios (`sudo`).
* **File Integrity Monitoring (FIM):** Vigilancia activa de cambios en `/etc`, `/usr/bin`, manifiestos Docker y archivos críticos de configuración del sistema.
* **Security Configuration Assessment (SCA):** Auditoría continua de hardening basada en benchmarks CIS sobre nodos Proxmox VE y contenedores Debian/Ubuntu.
* **Despliegue Automatizado:** Aprovisionamiento masivo de agentes mediante el playbook de Ansible [`monitoring-siem-agents.yml`](/Servicios/Ansible/Playbooks/monitoring-siem-agents.yml).
* **Acceso Protegido:** Dashboard expuesto internamente vía HTTPS detrás de **Nginx Proxy Manager** y autenticación federada con **Authentik SSO**.

## 🏗️ Flujo de Telemetría

```mermaid
flowchart LR
    subgraph Flota["Flota Monitoreada (21 Agentes)"]
        DevLab["🖥️ frankdevlab\nHost Proxmox VE + 13 LXCs"]
        BlueLab["🛡️ frankbluelab\nHost Proxmox VE + 7 LXCs"]
    end

    subgraph SIEM["Wazuh SIEM (LXC · frankbluelab)"]
        Manager["⚙️ Wazuh Manager\nHIDS · FIM · SCA"]
        Indexer["🗄️ Wazuh Indexer\nCorrelación de eventos"]
        Dash["📊 Wazuh Dashboard\nTLS vía NPM + Authentik"]
    end

    Alerts["🔔 Alertas\nntfy · Discord · Puck SRE"]

    DevLab -->|"TCP 1514/1515"| Manager
    BlueLab -->|"TCP 1514/1515"| Manager
    Manager --> Indexer
    Indexer --> Dash
    Manager -->|"Eventos Críticos"| Alerts
```