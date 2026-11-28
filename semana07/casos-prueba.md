# Casos de prueba — Semana 7

| N.º | Caso de prueba | Entrada | Resultado esperado | Código |
|---|---|---|---|---|
| 1 | Sin argumentos | Ninguno | Mostrar uso del programa | 2 |
| 2 | Ruta inexistente | `datos/no-existe.txt` | Mostrar error de ruta inexistente | 1 |
| 3 | Directorio | `datos/mi-dir` | Confirmar que es un directorio | 0 |
| 4 | Archivo normal | `datos/archivo.txt` | Mostrar información del archivo | 0 |
| 5 | Archivo vacío | `datos/vacio.txt` | Mostrar aviso de archivo vacío | 0 |
| 6 | Archivo sin lectura | `datos/sin-lectura.txt` | Mostrar error de permisos | 3 |
| 7 | Tipo desconocido | `/dev/null` | Mostrar error de tipo desconocido | 4 |
