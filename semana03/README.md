
# Semana 03 - Archivos, permisos y modelo multiusuario

## Objetivo

Aprender a crear, organizar, clasificar y administrar archivos y directorios mediante comandos de Bash, aplicando permisos de acceso.

## Que hace

El script `organizar-archivos.sh` realiza las siguientes actividades:

- Crea las carpetas necesarias.
- Genera 50 archivos de prueba, 10 por cada extension.
- Clasifica los archivos segun su extension.
- Aplica permisos mediante `chmod`.
- Muestra un resumen de los archivos clasificados.
- Permite repetir la ejecucion limpiando los resultados anteriores.

## Archivos

- `organizar-archivos.sh`: script principal.
- `README.md`: documentacion del laboratorio.
- `trabajo/`: carpeta temporal de archivos.
- `organized/`: carpeta de archivos clasificados.

Las carpetas `trabajo/` y `organized/` contienen archivos generados y no se versionan en Git.

## Como se ejecuta

Desde Git Bash:

```bash
cd /d/terminal-lab/semana03
bash organizar-archivos.sh
```

## Resumen de resultados

| Categoria | Cantidad |
|---|---:|
| Scripts | 10 |
| Documentos | 20 |
| Imagenes | 10 |
| Registros | 10 |
| Otros | 0 |
| **Total** | **50** |

## Permisos utilizados

| Categoria | Permiso | Significado |
|---|---:|---|
| Scripts | 755 | Lectura, escritura y ejecucion para el propietario; lectura y ejecucion para los demas |
| Documentos | 644 | Lectura y escritura para el propietario; lectura para los demas |
| Imagenes | 644 | Lectura y escritura para el propietario; lectura para los demas |
| Registros | 444 | Solo lectura |
| Directorios | 755 | Acceso y listado para los usuarios |

**Nota sobre el entorno:** El laboratorio se ejecuto en Windows mediante Git Bash. El permiso 755 de los scripts no se reflejo en `ls -l`; se observo 644. El permiso 444 de los registros y 755 de los directorios sí se reflejaron. La verificacion completa de permisos debe realizarse en Linux.

## Que se aprendio

- Crear archivos y directorios con `touch` y `mkdir`.
- Utilizar comodines.
- Mover archivos con `mv`.
- Clasificar archivos por extension.
- Aplicar permisos con `chmod`.
- Contar archivos con `wc -l`.
- Consultar directorios con `ls`.
- Automatizar tareas mediante scripts Bash.

## Que quedo pendiente

- Verificar todos los permisos en un entorno Linux real.
- Practicar `chown`, `chgrp`, `umask` y `ln` en Linux.

## Conclusion

Se desarrollo un script Bash que genera y clasifica correctamente 50 archivos en diferentes categorias. Tambien se aplicaron comandos de permisos y se documento la limitacion encontrada al trabajar con Git Bash en Windows.
