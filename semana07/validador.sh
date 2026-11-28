#!/usr/bin/env bash

# Verificar cantidad de argumentos
if [[ $# -ne 1 ]]; then
    echo "Uso: $0 <ruta>"
    exit 2
fi

# Verificar si la ruta existe
if [[ ! -e "$1" && ! -L "$1" ]]; then
    echo "Error: la ruta no existe"
    exit 1
fi

# Verificar si es un directorio
if [[ -d "$1" ]]; then
    echo "Es un directorio"
    exit 0
fi

# Verificar si es un archivo regular
if [[ -f "$1" ]]; then
    echo "Es un archivo regular"

    # Verificar permisos de lectura
    if [[ ! -r "$1" ]]; then
        echo "Error: no tiene permisos de lectura"
        exit 3
    fi

    # Mostrar información del archivo
    ls -l "$1"

    # Mostrar cantidad de líneas
    wc -l "$1"

    # Verificar si está vacío
    if [[ ! -s "$1" ]]; then
        echo "Aviso: el archivo está vacío"
    fi

    exit 0
fi

# Tipo de archivo desconocido
echo "Error: tipo de archivo desconocido"
exit 4
