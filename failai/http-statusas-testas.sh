#!/usr/bin/env bash

if ./failai/http-statusas.sh 200; then
  echo "200 patikra pavyko"
else
  echo "200 patikra nepavyko"
  exit 1
fi

KODAS=0
./failai/http-statusas.sh 500 || KODAS=$?
if [[ "$KODAS" -ne 1 ]]; then
  echo "500 patikra nepavyko: kodas $KODAS"
  exit 1
fi

echo "Visi statuso testai pavyko"
