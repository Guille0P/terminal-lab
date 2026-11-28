# Semana 6 - Scripts Bash

## Objetivo

Crear un script Bash para mostrar informacion del sistema,
del usuario y del almacenamiento.

## Archivo principal

- `info-sistema.sh`

## Opciones disponibles

| Opcion | Descripcion |
|---|---|
| Sin argumentos | Muestra resumen general del sistema |
| -u | Muestra informacion del usuario |
| -d | Muestra uso de disco |
| -h | Muestra ayuda |

## Codigos de salida

| Codigo | Descripcion |
|---|---|
| 0 | Ejecucion exitosa |
| 2 | Uso incorrecto u opcion invalida |

## Ejecucion

```bash
./info-sistema.sh
./info-sistema.sh -u
./info-sistema.sh -d
./info-sistema.sh -h
