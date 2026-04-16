README
================

# eliott.gottschalk.m1ecap

Package d’examen réalisé dans le cadre du module R avancé.

Ce package utilise le jeu de données `starwars` du package `dplyr`,
reconditionné sous le nom `base`.

## Contenu du package

Le package propose les fonctions suivantes :

- `filtre_base()` : filtre les observations selon l’espèce et la taille.
- `stats_base()` : calcule une statistique de taille par espèce.
- `plot_base()` : produit un graphique `ggplot2`.

## Jeu de données

Le package contient le jeu de données `base`, disponible après
chargement du package et issu du jeu de donnée “starwars” de R studio.

## Informations Git

Le premier commit de ce répertoire a été effectué le 16/04/2026 à 10h30.

## Réponse à la question Git de l’examen

\`\`\`bash git checkout master git commit -m “commit A”

git checkout -b branche-feature git commit -m “commit B”

git checkout master git merge branche-feature

git commit -m “commit C”
