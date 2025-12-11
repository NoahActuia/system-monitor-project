#!/bin/bash
#
# Miniscript de surveillance système
# Affiche l'utilisation CPU, RAM et l'espace disque.
#

echo "==============================="
echo "  Rapport de Surveillance Système"
echo "==============================="

# Les fonctionnalités seront ajoutées ci-dessous

# Fonctionnalité: Espace Disque
echo "\n--- Espace Disque ---"
# Affiche l'utilisation du disque racine
df -h / | awk 'NR==2{print "Espace utilisé: " $5 " (" $4 " restant)"}'

