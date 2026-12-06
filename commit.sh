#!/usr/bin/env bash

git status || exit 1

read -r -p "Ar tęsti? (taip/ne): " atsakymas

if [[ "$atsakymas" != "taip" ]]; then
  echo "Sustabdyta."
  exit 0
fi

commit_message="$1"

if [[ -z "$commit_message" ]]; then
  read -r -p "Įrašyk commit žinutę: " commit_message
fi

git add . && git commit -m "$commit_message" && git push && gh run watch
