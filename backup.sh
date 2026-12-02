#!/bin/bash

FECHA=$(date +%F)
DESTINO="/tmp/backup_$FECHA.tar.gz"

# Volcado de la base de datos myDB
mysqldump -u root -p'practicas,ISE' myDB > /tmp/myDB.sql

# Empaquetado y compresión (volcado + web)
tar -czvf $DESTINO /tmp/myDB.sql /var/www/html

# Limpieza del archivo temporal
rm /tmp/myDB.sql
