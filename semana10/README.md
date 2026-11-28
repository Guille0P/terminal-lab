

\# Semana 10 — PowerShell 7: otra terminal



\## Objetivo



Aprender a utilizar PowerShell 7 para explorar el sistema operativo, administrar archivos y descubrir comandos mediante cmdlets.



\## Requisitos



\- Windows.

\- PowerShell 7.

\- Git Bash.

\- Editor de texto.



\## Archivos del laboratorio



| Archivo | Descripcion |

|---|---|

| `explorar-sistema.ps1` | Script para explorar directorios y descubrir comandos. |

| `salida-ps.txt` | Resultado de la ejecucion del script. |

| `README.md` | Documentacion del laboratorio. |



\## Conceptos aprendidos



\- Uso de PowerShell 7.

\- Cmdlets con estructura Verbo-Sustantivo.

\- Uso de `Get-Command`.

\- Uso de `Get-Help`.

\- Navegacion y exploracion de directorios.

\- Funciones y parametros.

\- Uso de tuberias (Pipeline).

\- Seleccion y presentacion de objetos con `Select-Object` y `Format-Table`.



\## Funciones utilizadas



\### Get-DirInfo



Obtiene informacion de un directorio y devuelve sus elementos en forma de objetos.



\### Show-Seccion



Muestra el nombre del directorio, su descripcion y su contenido.



\## Directorios explorados



El script explora las siguientes rutas:



\- `/etc`: configuracion del sistema.

\- `/var`: datos variables.

\- `/home`: directorios de usuarios.

\- `/bin`: programas y comandos.

\- `/tmp`: archivos temporales.

\- `/proc`: informacion de procesos.



\*\*Nota:\*\* El laboratorio se ejecuto en Windows con PowerShell 7. Por ello, se utilizaron directorios y procesos equivalentes de Windows para representar las rutas propias de Linux.



\## Ejecucion



Desde la carpeta `semana10`, ejecutar:



```bash

pwsh -File ./explorar-sistema.ps1

```



Para guardar y visualizar la salida:



```bash

pwsh -File ./explorar-sistema.ps1 | tee salida-ps.txt

```



\## Resultado



El script se ejecuto correctamente y mostro:



\- Seis secciones de exploracion.

\- Comandos relacionados con `Item`.

\- Informacion de ayuda de `Get-ChildItem`.

\- Cantidad de elementos del directorio equivalente a `/etc`.

\- Mensaje final: `Exploracion completada.`



\## Conclusion



Se aprendio a utilizar PowerShell 7, trabajar con cmdlets, funciones, parametros y tuberias, y explorar informacion del sistema operativo.



