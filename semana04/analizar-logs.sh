#!/bin/bash
# analizar-logs.sh - Procesa acceso.log y genera un reporte de 4 secciones
# Autor: Estudiante
# Fecha: 2026-11-27
# Uso: bash analizar-logs.sh
# Descripcion: analiza IPs, estados HTTP, errores 500 y hora pico.

LOG="acceso.log"

# Verificar que exista el archivo de registros
if [ ! -f "$LOG" ]; then
  echo "Error: no se encuentra el archivo $LOG" >&2
  exit 1
fi

echo "=== Top 5 IP con mas peticiones ==="
awk '{ print $1}' "$LOG" | sort | uniq -c | sort -nr | head -n 5

echo ""
echo "=== Conteo por codigo de estado ==="
awk '{ print $9}' "$LOG" | sort | uniq -c | sort -n

echo ""
echo "=== Lineas con error 500 ==="
grep " 500 " "$LOG" || echo "(ninguna)"

echo ""
echo "=== Hora pico (hora con mas peticiones) ==="
cut -d'[' -f2 "$LOG" | cut -d':' -f2 | sort | uniq -c | sort -nr | head -n 1

echo ""
echo "Analisis completado."