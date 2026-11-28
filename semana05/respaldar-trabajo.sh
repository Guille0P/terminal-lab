#!/usr/bin/env bash

set -euo pipefail

# Directorio donde se encuentra el script
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Dias por defecto: 7
DIAS="${1:-7}"

# Directorio donde se guardaran los respaldos
DEST="$SCRIPT_DIR/respaldos"

# Nombre del respaldo
ARCHIVO="$DEST/respaldo-$(date +%F).tar.gz"

# Crear directorio de respaldos si no existe
mkdir -p "$DEST"

# Buscar archivos modificados en los ultimos dias
find "$SCRIPT_DIR" \
    -type f \
    -mtime "-$DIAS" \
    ! -name "*.tmp" \
    ! -name "*~" \
    ! -path "$DEST/*" \
    -print0 |
tar --null -czf "$ARCHIVO" --files-from=-

# Mostrar informacion del respaldo
echo "=================================="
echo "       RESPALDO COMPLETADO"
echo "=================================="
echo "Dias considerados: $DIAS"

# Contar archivos respaldados
CANTIDAD=$(tar -tzf "$ARCHIVO" | wc -l)

echo "Archivos respaldados: $CANTIDAD"

# Mostrar tamaño del respaldo
TAMANO=$(du -h "$ARCHIVO" | cut -f1)

echo "Tamaño del respaldo: $TAMANO"

# Mostrar ubicacion
echo "Archivo generado: $ARCHIVO"
