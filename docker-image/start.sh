#!/bin/bash

# Iniciar servicio SSH
service ssh start

# Verificar que SSH esté corriendo
echo "Verificando estado de SSH..."
service ssh status

# Mantener el contenedor corriendo
echo "Contenedor iniciado. SSH en puerto 22."
tail -f /dev/null