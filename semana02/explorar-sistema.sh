
#!/bin/bash
# explorar-sistema.sh - Explora directorios del sistema
# Autor: Guille0P
# Fecha: 2026-11-27
# Uso: bash explorar-sistema.sh
# Descripcion: explora seis directorios disponibles en Git Bash

SEP="--------------------------------------------------"

echo "EXPLORACION DEL SISTEMA"
echo "$SEP"

echo ""
echo "=== /etc ==="
echo "/etc guarda archivos de configuracion del sistema."
ls -la /etc 2>&1 | head -n 10
echo "$SEP"

echo ""
echo "=== /bin ==="
echo "/bin contiene comandos y programas ejecutables."
ls -la /bin 2>&1 | head -n 10
echo "$SEP"

echo ""
echo "=== /tmp ==="
echo "/tmp almacena archivos temporales."
ls -la /tmp 2>&1 | head -n 10
echo "$SEP"

echo ""
echo "=== /proc ==="
echo "/proc proporciona informacion sobre procesos y el sistema."
ls -la /proc 2>&1 | head -n 10
echo "$SEP"

echo ""
echo "=== /dev ==="
echo "/dev contiene interfaces para dispositivos y recursos del sistema."
ls -la /dev 2>&1 | head -n 10
echo "$SEP"

echo ""
echo "=== /usr ==="
echo "/usr contiene programas, utilidades y archivos de soporte."
ls -la /usr 2>&1 | head -n 10
echo "$SEP"

echo ""
echo "EXPLORACION FINALIZADA"
