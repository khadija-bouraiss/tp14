#!/bin/bash
PORT=8085
echo "Arrêt de l'application sur le port $PORT..."

# Trouve le PID utilisant le port et le tue proprement
PID=$(netstat -ano | grep :$PORT | grep LISTENING | awk '{print $5}' | head -n 1)

if [ -z "$PID" ]; then
    echo "Aucun processus trouvé sur le port $PORT."
else
    echo "Fermeture du processus PID: $PID"
    taskkill //F //PID $PID
    echo "Application arrêtée."
fi