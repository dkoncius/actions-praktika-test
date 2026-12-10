#!/usr/bin/env bash

# Testą paleisk iš repozitorijos šaknies.

# Aplanke yra abu reikalingi failai.
KODAS=0
./failai/projekto-patikra.sh failai/projektas >/dev/null || KODAS=$?
if [[ "$KODAS" -eq 0 ]]; then
  echo "✅ Pilno projekto patikra pavyko"
else
  echo "❌ Pilno projekto patikra nepavyko: kodas $KODAS"
  exit 1
fi

# Nurodyto aplanko nėra.
KODAS=0
./failai/projekto-patikra.sh failai/projektas-nera >/dev/null || KODAS=$?
if [[ "$KODAS" -eq 1 ]]; then
  echo "✅ Nesamo aplanko patikra pavyko"
else
  echo "❌ Nesamo aplanko patikra nepavyko: kodas $KODAS"
  exit 1
fi

echo "Abi patikros pavyko"
