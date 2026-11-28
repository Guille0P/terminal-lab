\# Semana 04 - Procesamiento de texto y pipes



\## Objetivo



Aprender a procesar archivos de texto en Linux y Git Bash utilizando tuberías (pipes), redirecciones y comandos como grep, cut, sort, uniq, wc, sed y awk.



\## Descripción del laboratorio



En este laboratorio se creó un archivo de registros web llamado `acceso.log` con 20 peticiones simuladas.



Posteriormente, se desarrolló el script `analizar-logs.sh`, que utiliza tuberías para procesar los registros y generar un resumen de la actividad.



\## Archivos del laboratorio



| Archivo | Descripción |

|---|---|

| acceso.log | Contiene 20 registros de acceso web |

| analizar-logs.sh | Script que analiza los registros |

| reporte-ejemplo.txt | Evidencia del resultado del análisis |

| README.md | Documentación del laboratorio |



\## Procesamientos realizados



\### 1. Top 5 IP con más peticiones



Se identificaron las direcciones IP que realizaron más solicitudes al servidor.



\### 2. Conteo por código de estado



Se contabilizaron las respuestas HTTP:



\- 200: solicitudes correctas.

\- 404: recurso no encontrado.

\- 500: error interno del servidor.



\### 3. Líneas con error 500



Se utilizó grep para encontrar los registros que contienen el código de error 500.



\### 4. Hora pico



Se identificó la hora con mayor cantidad de peticiones mediante cut, sort y uniq.



\## Comandos utilizados



\- awk: extraer campos específicos.

\- grep: buscar patrones de texto.

\- cut: extraer partes de cada línea.

\- sort: ordenar resultados.

\- uniq -c: contar elementos repetidos.

\- head: mostrar los primeros resultados.

\- wc -l: contar líneas.

\- `>`: redirigir la salida a un archivo.

\- `|`: conectar comandos mediante tuberías.



\## Resultados obtenidos



\- Total de registros: 20.

\- IP con más peticiones: 192.168.1.45 (7 peticiones).

\- Código HTTP 200: 15 registros.

\- Código HTTP 404: 2 registros.

\- Código HTTP 500: 3 registros.

\- Hora pico: 14:00, con 6 peticiones.



\## Ejecución



Para ejecutar el análisis:



```bash

bash analizar-logs.sh

