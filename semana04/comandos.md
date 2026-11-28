\# Semana 04 - Referencia de comandos



\## 1. Redirecciones



| Comando | Función |

|---|---|

| `>` | Envía la salida a un archivo y reemplaza su contenido |

| `>>` | Agrega la salida al final de un archivo |

| `<` | Utiliza un archivo como entrada estándar |

| `2>` | Redirige los errores |



\## 2. Tuberías (pipes)



El símbolo `|` conecta la salida de un comando con la entrada del siguiente.



Ejemplo:



```bash

cat acceso.log | grep "500"

