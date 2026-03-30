#!/bin/bash
echo "Vérification de l'état de l'application..."

# On utilise -ki pour ignorer les erreurs SSL et la casse (UP/up)
STATUS=$(curl -sk http://localhost:8085/actuator/health | grep -io "UP" | head -n 1)

if [ "$STATUS" = "UP" ] || [ "$STATUS" = "up" ]; then
    echo "L'application est opérationnelle (UP)."
else
    echo "L'application est indisponible ou en erreur. (Reçu: $STATUS)"
    exit 1
fi