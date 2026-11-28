# Semana 05 - Búsqueda, archivado y entorno propio

## Objetivo

Practicar búsquedas de archivos, variables de entorno, archivado,
compresión y personalización del entorno Bash.

## Comandos de búsqueda

- `find . -name "a.txt"`: buscar por nombre.
- `find . -type f -name "*.txt"`: buscar archivos por extensión.
- `find . -type d`: buscar directorios.
- `find . -type f -size +0c`: buscar archivos mayores a cero bytes.
- `find . -type f -mtime -1`: buscar archivos modificados recientemente.
- `find . -type f -name "*.tmp"`: buscar archivos temporales.

## Variables de entorno

- `HOME`: directorio personal.
- `USER`: usuario actual.
- `PWD`: directorio actual.
- `SHELL`: shell utilizada.
- `PATH`: rutas donde se buscan los programas.

## Comandos de localización

- `which bash`: muestra la ubicación de Bash.
- `which git`: muestra la ubicación de Git.
- `type cd`: identifica un comando interno.
- `type tar`: muestra cómo Bash reconoce el comando.

## Archivado y compresión

Crear un archivo TAR:

    tar -cf archivos-prueba.tar datos/

Comprimir con gzip:

    gzip -k archivos-prueba.tar

Mostrar el contenido:

    tar -tzf archivos-prueba.tar.gz

## Script principal

`respaldar-trabajo.sh` crea respaldos comprimidos de los archivos
modificados durante los últimos 7 días por defecto.

Se puede indicar otro período:

    ./respaldar-trabajo.sh 30

El script excluye archivos `.tmp`, archivos terminados en `~`
y el directorio de respaldos.

## Instalación

Instalar en la carpeta personal:

    mkdir -p ~/bin
    cp respaldar-trabajo.sh ~/bin/respaldar-trabajo
    chmod +x ~/bin/respaldar-trabajo

Agregar al PATH:

    export PATH="$HOME/bin:$PATH"

Para conservarlo en futuras terminales, agregar la línea a `~/.bashrc`
y ejecutar:

    source ~/.bashrc

Después se puede ejecutar:

    respaldar-trabajo 30

## Archivos de práctica

- `datos/a.txt`
- `datos/b.txt`
- `datos/nota.log`
- `viejo.tmp`

## Entorno utilizado

Windows con Git Bash.

Algunas herramientas específicas de Linux como `locate` y `updatedb`
pueden no estar disponibles en Git Bash. Se utiliza `find` como
herramienta de búsqueda disponible.
