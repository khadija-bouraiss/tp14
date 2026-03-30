#!/bin/bash
echo "Démarrage de l'application Spring Boot..."
# On utilise ./mvnw au lieu de mvn pour être indépendant de l'installation locale
nohup ./mvnw spring-boot:run > logs/app.log 2>&1 &
echo "Application démarrée avec succès (PID : $!)"