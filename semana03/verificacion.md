# Verificación - Semana 03

## 1. Ejecución del programa

Se ejecutó el script `organizar-archivos.sh` utilizando Git Bash.

## 2. Resultados obtenidos

| Categoría | Cantidad |
|---|---:|
| Scripts | 10 |
| Documentos | 20 |
| Imágenes | 10 |
| Registros | 10 |
| Otros | 0 |
| **Total** | **50** |

## 3. Verificación de permisos

Se comprobaron los permisos con el comando `ls -l`.

- Documentos: 644.
- Imágenes: 644.
- Registros: 444.
- Directorios: 755.
- Scripts: Git Bash en Windows mostró 644, aunque se ejecutó `chmod 755`.

## 4. Limitación del entorno

El laboratorio se realizó en Windows mediante Git Bash. Los permisos de ejecución no se reflejan igual que en Linux.

## 5. Conclusión

El programa generó y clasificó correctamente los 50 archivos en sus respectivas categorías. Se documentaron las diferencias de permisos encontradas en el entorno Windows.