#!/bin/bash
#
# Miniscript de surveillance système
# Affiche l'utilisation CPU, RAM et l'espace disque.
#

echo "==============================="
echo "  Rapport de Surveillance Système"
echo "==============================="

# Les fonctionnalités seront ajoutées ci-dessous

# Fonctionnalité: Utilisation RAM
echo "\n--- Utilisation RAM ---"
# ERREUR VOLONTAIRE: $5 est utilisé au lieu de $3 pour la mémoire utilisée.
# Cela affichera une valeur incorrecte.
free -m | awk 'NR==2{print "Utilisée (BUGGED):", $5 "MB", "Totale:", $2 "MB"}'

