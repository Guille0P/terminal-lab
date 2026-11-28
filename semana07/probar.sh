#!/usr/bin/env bash

set -uo pipefail

echo "=================================="
echo " PRUEBAS DEL VALIDADOR - SEMANA 7"
echo "=================================="

correctas=0
fallidas=0

probar() {
    descripcion="$1"
    esperado="$2"
    shift 2

    ./validador.sh "$@" > /dev/null 2>&1
    obtenido=$?

    if [[ "$obtenido" -eq "$esperado" ]]; then
        echo "[OK] $descripcion"
        ((correctas++))
    else
        echo "[ERROR] $descripcion"
        echo "  Esperado: $esperado"
        echo "  Obtenido: $obtenido"
        ((fallidas++))
    fi
}

probar "Sin argumentos" 2
probar "Ruta inexistente" 1 "datos/no-existe.txt"
probar "Directorio" 0 "datos/mi-dir"
probar "Archivo normal" 0 "datos/archivo.txt"
probar "Archivo vacío" 0 "datos/vacio.txt"
probar "Archivo sin lectura" 3 "datos/sin-lectura.txt"
probar "Tipo desconocido" 4 "/dev/null"

echo "=================================="
echo "Pruebas correctas: $correctas"
echo "Pruebas fallidas: $fallidas"
echo "=================================="

if [[ "$fallidas" -eq 0 ]]; then
    exit 0
else
    exit 1
fi
