#!/bin/bash
echo "Compilation du projet Spring Boot..."
# REMPLACEZ mvn par ./mvnw
./mvnw clean package -DskipTests

echo "Déploiement de la nouvelle version..."
# On utilise java -jar pour lancer le fichier généré dans target/
java -jar target/*.jar > logs/deploy.log 2>&1 &
echo "Nouvelle version déployée avec succès (PID : $!)"