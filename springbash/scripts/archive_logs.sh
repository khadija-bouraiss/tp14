#!/bin/bash
DATE=$(date +%Y%m%d_%H%M)
ARCHIVE_NAME="logs_$DATE.tar.gz"

echo "Archivage des logs dans $ARCHIVE_NAME..."
# -c: create, -z: gzip, -f: file
tar -czf "$ARCHIVE_NAME" logs/

echo "Archive créée avec succès. Nettoyage du dossier logs..."
# Optionnel : vider les logs après archivage
# rm logs/*.log