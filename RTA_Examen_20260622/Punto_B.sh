#!/bin/bash
USUARIO_ORIGEN=$1
LISTA=$2
HASH=$(sudo grep "^$USUARIO_ORIGEN:" /etc/shadow | awk -F ":" "{print \$2}")
for LINEA in $(cat $LISTA | grep -v ^#); do
    USUARIO=$(echo $LINEA | awk -F "," "{print \$1}")
    GRUPO=$(echo $LINEA | awk -F "," "{print \$2}")
    HOME=$(echo $LINEA | awk -F "," "{print \$3}")
    sudo groupadd $GRUPO 2>/dev/null
    sudo useradd -m -d $HOME -g $GRUPO -s /bin/bash -p "$HASH" $USUARIO 2>/dev/null
done
