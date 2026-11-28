# Semana 7 — Bash: condicionales

## 1. Objetivo

Aprender a utilizar estructuras condicionales en Bash para validar argumentos, rutas, directorios, archivos y permisos.

## 2. Conceptos aprendidos

- Condicional if, elif y else.
- Pruebas con [[ ]].
- Operadores lógicos.
- Verificación de archivos y directorios.
- Códigos de salida.
- Estructuras case.

## 3. Archivos del laboratorio

| Archivo | Descripción |
|---|---|
| casos-prueba.md | Tabla de casos de prueba |
| validador.sh | Programa de validación |
| probar.sh | Ejecutor automático |
| datos/archivo.txt | Archivo con contenido |
| datos/vacio.txt | Archivo vacío |
| datos/sin-lectura.txt | Archivo para probar permisos |
| datos/mi-dir | Directorio de prueba |

## 4. Códigos de salida

| Código | Significado |
|---|---|
| 0 | Ejecución correcta |
| 1 | Ruta inexistente |
| 2 | Cantidad incorrecta de argumentos |
| 3 | Sin permisos de lectura |
| 4 | Tipo de archivo desconocido |

## 5. Ejecución

Para ejecutar el validador:

    ./validador.sh datos/archivo.txt

Para ejecutar las pruebas automáticas:

    ./probar.sh

## 6. Resultados

Se realizaron siete casos de prueba.

Seis pruebas funcionaron correctamente en Git Bash sobre Windows. La prueba de permisos de lectura presentó una limitación del entorno, porque Windows no reproduce necesariamente el comportamiento de permisos de Linux.

## 7. Conclusión

Se aprendió a utilizar condicionales en Bash para validar argumentos, comprobar rutas y reconocer archivos y directorios.
