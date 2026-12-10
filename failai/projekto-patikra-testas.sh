#!/usr/bin/env bash

# Testą paleisk iš failai aplanko.

# Aplanke yra abu reikalingi failai.
KODAS=0
./projekto-patikra.sh projektas README.md config.txt >/dev/null || KODAS=$?
if [[ "$KODAS" -eq 0 ]]; then
  echo "✅ Abu failai projekte yra"
else
  echo "❌ Projekto patikra nepavyko: kodas $KODAS"
  exit 1
fi

# Nurodyto aplanko nėra.
KODAS=0
./projekto-patikra.sh projektas-nera README.md config.txt >/dev/null || KODAS=$?
if [[ "$KODAS" -eq 1 ]]; then
  echo "✅ Nesamo aplanko patikra pavyko"
else
  echo "❌ Nesamo aplanko patikra nepavyko: kodas $KODAS"
  exit 1
fi

echo "Abi patikros pavyko"
