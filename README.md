# server-stats.sh

Análisis básico de rendimiento para servidores Linux.  
Este script proporciona una visión rápida y clara del estado de tu servidor, incluyendo uso de CPU, memoria, disco, procesos activos y métricas del sistema. Ideal para administradores, desarrolladores y entornos DevOps que necesitan monitoreo puntual desde la terminal.

Proyecto publicado en: [roadmap.sh/projects/server-stats](https://roadmap.sh/projects/server-stats)

## Características

- Uso total de CPU
- Uso total de memoria (libre vs. usada, con porcentaje)
- Uso total del disco (libre vs. usado, con porcentaje)
- Top 5 procesos por uso de CPU
- Top 5 procesos por uso de memoria
- Versión del sistema operativo
- Tiempo de actividad (uptime)
- Promedio de carga del sistema
- Número de usuarios conectados
- Intentos fallidos de inicio de sesión (últimas 24 horas)

## Requisitos

- Sistema operativo Linux (Ubuntu, Debian, etc.)
- Bash shell
- Permisos de ejecución sobre el script
- Acceso a comandos estándar: `top`, `free`, `df`, `ps`, `lsb_release`, `uptime`, `who`, `journalctl`

## Instalación

1. Clona el repositorio o descarga el archivo:
   ```bash
   git clone https://github.com/tuusuario/server-stats
   cd server-stats
   ```

2. Da permisos de ejecución:
    ```bash
    chmod +x server-stats.sh
    ```
## Uso
Ejecuta el script desde la terminal:

```bash
./server-stats.sh
```
Salida esperada:
```bash
==================== SERVER STATS ====================

CPU Usage:
Total CPU Usage: 12.5%

Memory Usage:
Used: 742.4 MB / Total: 7562.0 MB (9.8%)

Disk Usage:
Used: 5.3G / Total: 1007G (1% used)

Top 5 CPU Consuming Processes:
...

Top 5 Memory Consuming Processes:
...

OS Version:
Description: Ubuntu 24.04.3 LTS

Uptime:
up 3 minutes

Load Average:
0.08, 0.07, 0.02

Logged in Users:
1

Failed Login Attempts (last 24 hours):
0

======================================================
```
