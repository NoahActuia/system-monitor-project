#!/bin/bash
#
# Miniscript de surveillance système
# Affiche l'utilisation CPU, RAM et l'espace disque.
#

echo "==============================="
echo "  Rapport de Surveillance Système"
echo "==============================="

# Les fonctionnalités seront ajoutées ci-dessous

# Fonctionnalité: Utilisation CPU
echo "\n--- Utilisation CPU ---"
# Affiche le pourcentage d'utilisation CPU total (100 - idle)
top -bn1 | grep "Cpu(s)" | sed "s/., ([0-9.])% id.*/\1/" | awk '{print "Utilisation: " 100 - $1 " %"}'

