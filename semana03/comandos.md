# Guía de comandos - Semana 03

## 1. Creación de archivos y directorios

- `touch archivo.txt`: crea un archivo vacío.
- `mkdir carpeta`: crea un directorio.
- `mkdir -p carpeta/subcarpeta`: crea directorios anidados.

## 2. Eliminación de archivos y directorios

- `rm archivo.txt`: elimina un archivo.
- `rm -r carpeta`: elimina un directorio y su contenido.
- `rm -i archivo.txt`: solicita confirmación antes de eliminar.
- `rmdir carpeta`: elimina un directorio vacío.

## 3. Copia y movimiento

- `cp origen destino`: copia un archivo.
- `cp -r carpeta destino`: copia un directorio.
- `mv origen destino`: mueve o cambia el nombre de un archivo.

## 4. Información de archivos y usuarios

- `ls -l`: muestra archivos con detalles.
- `ls -ld carpeta`: muestra información de un directorio.
- `stat archivo`: muestra información del archivo.
- `whoami`: muestra el usuario actual.
- `id`: muestra información de identificación del usuario.
- `groups`: muestra los grupos del usuario.

## 5. Permisos

- `chmod 755 archivo`: propietario con permisos completos y grupo y otros con lectura y ejecución.
- `chmod 644 archivo`: propietario con lectura y escritura; grupo y otros con lectura.
- `chmod 600 archivo`: solo el propietario puede leer y escribir.
- `chmod 444 archivo`: todos pueden leer, pero nadie puede escribir.

## 6. Otros comandos

- `umask`: consulta la máscara de permisos predeterminada.
- `ln archivo enlace`: crea un enlace físico.
- `ln -s archivo enlace`: crea un enlace simbólico.
- `tar`: permite empaquetar archivos.

## Nota sobre el entorno

Esta práctica se realizó utilizando Git Bash en Windows. Algunos comandos y permisos pueden comportarse de manera diferente respecto a una distribución Linux.