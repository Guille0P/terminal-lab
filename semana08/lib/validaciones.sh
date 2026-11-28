# Validaciones de entrada del gestor de tareas

# Rechazar descripciones vacías o con solo espacios
validar_no_vacia() {
    local descripcion="$1"

    if [[ -z "$descripcion" || -z "${descripcion// /}" ]]; then
        echo "La descripcion no puede estar vacia" >&2
        return 1
    fi

    return 0
}

# Verificar que el ID sea un número entero
validar_id() {
    local id="$1"

    if [[ ! "$id" =~ ^[0-9]+$ ]]; then
        echo "El id debe ser un numero" >&2
        return 1
    fi

    return 0
}
