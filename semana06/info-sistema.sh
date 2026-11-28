#!/bin/bash
# info-sistema.sh - Reporte del sistema con opciones -u, -d y -h
# Autor: Nombre Apellido
# Fecha: 2026-11-28
# Uso: ./info-sistema.sh [-u] [-d] [-h]
# Codigos de salida: 0 exito, 2 uso incorrecto

set -euo pipefail

uso() {
    echo "Uso: $0 [-u] [-d] [-h]" >&2
    echo "  sin argumentos: resumen general del sistema" >&2
    echo "  -u: datos del usuario" >&2
    echo "  -d: uso de disco" >&2
    echo "  -h: muestra esta ayuda" >&2
    exit 2
}

if [[ "${1:-}" == "-h" ]]; then
    uso
fi

OPCION="${1:-}"

case "$OPCION" in
    "")
        echo "=== Sistema ==="
        uname -a

        echo "=== Sistema operativo ==="
        powershell.exe -NoProfile -Command "(Get-CimInstance Win32_OperatingSystem).Caption"

        echo "=== Memoria ==="
        powershell.exe -NoProfile -Command "'Memoria total: {0:N2} MB' -f ((Get-CimInstance Win32_OperatingSystem).TotalVisibleMemorySize / 1024)"

        echo "=== Tiempo de actividad ==="
        powershell.exe -NoProfile -Command "'Inicio del sistema: {0}' -f (Get-CimInstance Win32_OperatingSystem).LastBootUpTime"
        ;;
    -u)
        echo "=== Usuario ==="
        whoami
        
        echo "=== Identificacion del usuario ==="
        id
 
        echo "=== Grupos ==="
        echo "ID del grupo principal:"
        id -g
        ;;
    -d) echo "=== Uso de disco ==="
        df -h
        ;;
     *) echo "Error: opcion no valida" >&2
        uso
        ;;
esac

exit 0
