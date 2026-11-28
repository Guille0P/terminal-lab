# Semana 9: Procesos y señales

## 1. Objetivo

Aprender a consultar, monitorear y administrar procesos mediante comandos de Bash y señales del sistema.

## 2. Archivos

- monitor-procesos.sh: script para monitorear procesos y administrar señales.
- reporte-ejemplo.txt: resultado de una ejecución del script.
- README.md: documentación del laboratorio.

## 3. Ejecución

Desde la carpeta principal del repositorio:

    ./semana09/monitor-procesos.sh

Para generar el reporte:

    ./semana09/monitor-procesos.sh > semana09/reporte-ejemplo.txt

## 4. Conceptos aprendidos

- Identificación de procesos mediante PID.
- Consulta de procesos y consumo de recursos.
- Ejecución de procesos en segundo plano.
- Uso de jobs y ps.
- Envío de señales SIGTERM y SIGKILL.
- Verificación de la finalización de procesos.

## 5. Compatibilidad

En Linux se utilizan las opciones de ps para consultar procesos y contar sus estados R, S, D, T y Z.

En Git Bash sobre Windows se utiliza PowerShell para consultar los procesos, porque la versión de ps de MSYS no admite todas las opciones de Linux.

PowerShell muestra el tiempo de CPU acumulado. El conteo de estados Linux no está disponible en esta modalidad.

## 6. Resultado

El script permite monitorear procesos, iniciar un proceso de prueba en segundo plano y finalizarlo utilizando señales.
