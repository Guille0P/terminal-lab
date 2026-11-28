# Operaciones sobre el archivo CSV de tareas

listar_tareas() {
    echo "--- Tareas ---"

    if [[ $(wc -l < "$DATOS") -le 1 ]]; then
        echo "No hay tareas registradas"
        return 0
    fi

    while IFS=',' read -r id descripcion estado fecha; do
        echo "$id -> $descripcion ($estado, $fecha)"
    done < <(tail -n +2 "$DATOS")
}

agregar_tarea() {
    local desc id

    read -rp "Descripcion (sin comas): " desc

    validar_no_vacia "$desc" || return 1

    if [[ "$desc" == *,* ]]; then
        echo "La descripcion no debe contener comas" >&2
        return 1
    fi

    id=$(awk -F, 'NR > 1 && $1 > max {max=$1} END {print max+1}' "$DATOS")

    echo "$id,$desc,pendiente,$(date +%F)" >> "$DATOS"

    echo "Tarea $id agregada."
}

completar_tarea() {
    local id

    read -rp "Id de la tarea a completar: " id

    validar_id "$id" || return 1

    if ! awk -F, -v id="$id" 'NR > 1 && $1 == id {encontrada=1} END {exit !encontrada}' "$DATOS"; then
        echo "No existe la tarea $id"
        return 1
    fi

    awk -F, -v id="$id" 'BEGIN {OFS=","} NR > 1 && $1 == id {$3="completada"} {print}' "$DATOS" > "$DATOS.tmp" &&
        mv "$DATOS.tmp" "$DATOS"

    echo "Tarea $id completada."
}

eliminar_tarea() {
    local id

    read -rp "Id de la tarea a eliminar: " id

    validar_id "$id" || return 1

    if ! awk -F, -v id="$id" 'NR > 1 && $1 == id {encontrada=1} END {exit !encontrada}' "$DATOS"; then
        echo "No existe la tarea $id"
        return 1
    fi

    grep -v "^$id," "$DATOS" > "$DATOS.tmp" || true

    mv "$DATOS.tmp" "$DATOS"

    echo "Tarea $id eliminada."
}
