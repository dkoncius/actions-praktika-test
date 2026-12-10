#!/usr/bin/env bash

if [[ "$#" -ne 3 ]]; then
  echo "Naudojimas: $0 <aplankas> <failas1> <failas2>"
  exit 1
fi

APLANKALAS=$1
FAILAS1=$2
FAILAS2=$3

if [[ -d "$APLANKALAS" && -f "$APLANKALAS/$FAILAS1" && -f "$APLANKALAS/$FAILAS2" ]]; then
  echo "Projektas paruoštas"
  exit 0
else
  echo "Trūksta projekto aplanko arba failų"
  exit 1
fi
