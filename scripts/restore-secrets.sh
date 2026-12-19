#!/usr/bin/env bash
# Uso: restore-secrets.sh /caminho/secrets-YYYYMMDD.tar.gpg
set -euo pipefail
FILE="${1:?informe o arquivo .tar.gpg}"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
gpg --decrypt "$FILE" | tar -C "$TMP" -xf -
B="$TMP/bundle"
gpg --import "$B/gpg-secret.asc"
gpg --import-ownertrust "$B/gpg-ownertrust.txt"
mkdir -p ~/.ssh && chmod 700 ~/.ssh
cp -an "$B"/ssh/. ~/.ssh/ && chmod 600 ~/.ssh/id_* 2>/dev/null || true
chmod 644 ~/.ssh/*.pub 2>/dev/null || true
mkdir -p ~/keys && cp -an "$B"/keys/. ~/keys/
[ -d "$B/private" ] && cp -an "$B/private/." ~/
echo "Restaurado. Teste: ssh -T git@github.com  e  git commit -S"
