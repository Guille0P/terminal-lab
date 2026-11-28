#!/usr/bin/env bash

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
USER_NAME="${USER:-$(whoami)}"

echo "=== Monitor de procesos ==="
echo "Usuario: $USER_NAME"
echo "Fecha: $(date)"

# Detectar si ps admite las opciones de Linux.
if ps -u "$USER_NAME" -o pid,stat,%cpu,%mem,comm --sort=-%cpu >/dev/null 2>&1; then
    MODO_LINUX=1
else
    MODO_LINUX=0
fi

echo
echo "=== Procesos del usuario ordenados por CPU ==="

if [[ "$MODO_LINUX" -eq 1 ]]; then
    ps -u "$USER_NAME" -o pid,stat,%cpu,%mem,comm --sort=-%cpu | head -n 20
else
    powershell.exe -NoProfile -Command '
    Get-Process |
    Sort-Object CPU -Descending |
    Select-Object -First 20 Id,ProcessName,CPU,
    @{Name="MemoriaMB";Expression={[math]::Round($_.WorkingSet64/1MB,1)}} |
    Format-Table -AutoSize'
fi

echo
echo "=== Proceso de mayor consumo ==="

if [[ "$MODO_LINUX" -eq 1 ]]; then
    ps -u "$USER_NAME" -o pid,stat,%cpu,%mem,comm --sort=-%cpu | head -n 2
else
    powershell.exe -NoProfile -Command '
    $p = Get-Process |
    Where-Object {$_.CPU -ne $null} |
    Sort-Object CPU -Descending |
    Select-Object -First 1
    if ($p) {
        $p | Select-Object Id,ProcessName,CPU | Format-Table -AutoSize
    } else {
        Write-Output "No se encontraron procesos."
    }'
fi

echo
echo "=== Conteo por estado ==="

if [[ "$MODO_LINUX" -eq 1 ]]; then
    ps -u "$USER_NAME" -o stat= |
    awk '{print substr($1,1,1)}' |
    sort |
    uniq -c
else
    echo "No disponible en Git Bash: Windows no expone los estados Linux R/S/D/T/Z."
    echo "El conteo se realiza al ejecutar el script en Linux."
fi

echo
echo "=== Proceso de prueba ==="

sleep 60 &
PID=$!

echo "Proceso de prueba lanzado con PID=$PID"
ps -p "$PID"
jobs -l

echo
echo "=== Terminación en dos etapas ==="

echo "Enviando SIGTERM al proceso $PID..."
kill -TERM "$PID" 2>/dev/null || true

sleep 1

if kill -0 "$PID" 2>/dev/null; then
    echo "El proceso sigue activo. Enviando SIGKILL..."
    kill -KILL "$PID" 2>/dev/null || true
else
    echo "Proceso finalizado correctamente con SIGTERM."
fi

wait "$PID" 2>/dev/null || true

echo
echo "Monitoreo completado."
