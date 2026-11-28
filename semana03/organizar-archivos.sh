
#!/bin/bash
# organizar-archivos.sh - Clasifica archivos por extension y aplica permisos
# Autor: Estudiante
# Fecha: 2026-11-27
# Uso: bash organizar-archivos.sh
# Descripcion: genera 50 archivos y los clasifica por extension.

# Crear carpetas de trabajo y destino
mkdir -p trabajo
mkdir -p organized/scripts organized/documentos organized/imagenes
mkdir -p organized/registros organized/otros

# Limpiar resultados anteriores
rm -f organized/scripts/*
rm -f organized/documentos/*
rm -f organized/imagenes/*
rm -f organized/registros/*
rm -f organized/otros/*

# Generar 50 archivos (10 por extension)
touch trabajo/archivo{1..10}.sh
touch trabajo/doc{1..10}.txt
touch trabajo/foto{1..10}.jpg
touch trabajo/reg{1..10}.log
touch trabajo/nota{1..10}.md

# Mostrar cantidad de archivos generados
echo -n "Archivos generados: "
ls -1 trabajo | wc -l

# Clasificar archivos por extension
mv trabajo/*.sh organized/scripts/
mv trabajo/*.txt organized/documentos/
mv trabajo/*.md organized/documentos/
mv trabajo/*.jpg organized/imagenes/
mv trabajo/*.log organized/registros/

echo "Clasificacion de archivos completada."

# Aplicar permisos por categoria
chmod 755 organized/scripts/*.sh
chmod 644 organized/documentos/* organized/imagenes/*
chmod 444 organized/registros/*

# Aplicar permisos a las carpetas
chmod 755 organized organized/scripts organized/documentos
chmod 755 organized/imagenes organized/registros organized/otros

# Mostrar resumen final
echo "Resumen por categoria:"
echo -n "scripts: "
ls -1 organized/scripts | wc -l
echo -n "documentos: "
ls -1 organized/documentos | wc -l
echo -n "imagenes: "
ls -1 organized/imagenes | wc -l
echo -n "registros: "
ls -1 organized/registros | wc -l
echo -n "otros: "
ls -1 organized/otros | wc -l

echo "Clasificacion completada."
