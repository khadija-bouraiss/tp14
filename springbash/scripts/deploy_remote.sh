#!/bin/bash
# Remplacez par vos vraies informations de serveur si nécessaire
USER="etudiante"
HOST="192.168.1.100"
DEST="/opt/apps/"

echo "Transfert du fichier JAR vers le serveur distant..."
# scp (Secure Copy) utilise SSH pour transférer le fichier
scp target/*.jar $USER@$HOST:$DEST

if [ $? -eq 0 ]; then
    echo "Transfert réussi sur $HOST."
else
    echo "Erreur lors du transfert SSH."
fi