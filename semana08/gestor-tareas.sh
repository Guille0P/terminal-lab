#!/usr/bin/env bash

set -euo pipefail

# Obtener la ubicacion de este script
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Archivo donde se guardan las tareas
DATOS="$SCRIPT_DIR/datos/tareas.csv"

# Crear el archivo CSV si no existe
if [[ ! -f "$DATOS" ]]; then
    mkdir -p "$SCRIPT_DIR/datos"
    echo "id,descripcion,estado,fecha" > "$DATOS"
fi

# Cargar las funciones
source "$SCRIPT_DIR/lib/validaciones.sh"
source "$SCRIPT_DIR/lib/tareas.sh"

# Menu principal
while true; do
    echo ""
    echo "===== GESTOR DE TAREAS ====="
    echo "1. Listar tareas"
    echo "2. Agregar tarea"
    echo "3. Completar tarea"
    echo "4. Eliminar tarea"
    echo "5. Salir"

    read -rp "Seleccione una opcion: " opcion

    case "$opcion" in
        1)
            listar_tareas
            ;;
        2)
            agregar_tarea || true
            ;;
        3)
            completar_tarea || true
            ;;
        4)
            eliminar_tarea || true
            ;;
        5)
            echo "Hasta luego."
            exit 0
            ;;
        *)
            echo "Opcion invalida."
            ;;
    esac
done
