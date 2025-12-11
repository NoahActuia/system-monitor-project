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

# Fonctionnalité: Utilisation RAM
echo "\n--- Utilisation RAM ---"
# ERREUR VOLONTAIRE: $5 est utilisé au lieu de $3 pour la mémoire utilisée.
# Cela affichera une valeur incorrecte.
free -m | awk 'NR==2{print "Utilisée (BUGGED):", $5 "MB", "Totale:", $2 "MB"}'

# Fonctionnalité: Espace Disque
echo "\n--- Espace Disque ---"
# Affiche l'utilisation du disque racine
df -h / | awk 'NR==2{print "Espace utilisé: " $5 " (" $4 " restant)"}'

