#!/usr/bin/env bash
# Clona as distros do manifesto em ~/.config/<nome>. Nunca sobrescreve pasta existente.
set -euo pipefail
LIST="$(cd "$(dirname "$0")/.." && pwd)/config/nvim-distros/distros.txt"
while read -r name url _; do
  [[ -z "${name:-}" || "$name" == \#* ]] && continue
  dst="$HOME/.config/$name"
  if [ -e "$dst" ]; then echo "ok (já existe): $name"; continue; fi
  git clone "$url" "$dst" && echo "clonado: $name"
done < "$LIST"
