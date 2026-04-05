#!/bin/bash

#Couleurs
RED="\033[0;31m"
GREEN="\033[0;32m"
BLUE="\033[0;34m"
NC="\033[0m"#sans couleurs
source /etc/os-release

#Verification qu'on est sur Fedora
if [ "$ID" != "fedora" ]; then
  echo -e "${RED}Erreur : ce script est compatible unniquement sur Fedora${NC}"
  exit 1
fi

#Mise à jour du système
echo -e "${BLUE}Info : mise a jour du système${NC}"

if sudo dnf update -y ; then
  echo -e "${BLUE}Info : mises à jour du système réussite${NC}"
else
  echo -e "${RED}Erreur : mises à jour du système échoué${NC}"
  exit 1
fi

#Instllation des packages de base
echo -e "${BLUE}Info : installation des paquets de base${NC}"
while read -r package
do
  if [ -z "$package" ]; then
    continue
  fi

  echo -e "${BLUE}Info : installation de $package... ${NC}"
  if sudo dnf install -y "$package"; then
    echo -e "${GREEN}OK : $package installé !${NC}"
  else
    echo -e "${RED}Erreur : échec de l'installation de $package${NC}"
    exit 1
  fi
done < packages/base.txt



