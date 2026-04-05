# Linux Setup Fedora

> C'est un script bash qui permet d'automatiser la configuration d'un environnement de développement sur Fedora

## Fonctionnalité

- Vérifie que la distribution est bien Fedora
- Met a jour le système automatiquement
- installe des paquets depuis un fichier (packages/base.txt)
- Gestion des erreurs
- Affichag avec logs coloré (INFO/OK/ERREUR)

## Installation

- Clone le projet :
  git clone https://github.com/Andaloussi212/linux-setup-fedora.git
  cd linux-setup-fedora

- Rend le script executable :
  chmod +x install.sh

- Lance le script
  ./install.sh

## Structure du projet :

linux-setup-fedora/
install.sh
packages/
base.txt
configs/
README.md

## Ce que ce projet m'as appris

- Utilisation concret du bash
- Automatisation sous Linux
- Gestion des erreurs et logique
- Lecture de fichier en bash

## Prérequis

- Fedora unniquement
- accès sudo

## Amélioration futures

- Menu interactif
- installation de paquets supplémentaires (dev (ou autre n'hésiter pas à proposer))
- vérification de paquets déjà installé
- support d'autres distributions (ubuntu, etc...)
