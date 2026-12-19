#!/usr/bin/env bash
# Gera ~/secrets-backup/secrets-YYYYMMDD.tar.gpg (criptografado com senha, AES256).
# Contém: chave privada GPG, chaves SSH, keystores Android (~/keys).
set -euo pipefail
OUT="$HOME/secrets-backup"; mkdir -p "$OUT"; chmod 700 "$OUT"
KEYID="${GPG_KEY_ID:-2EAB65F7232BE9F5}"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/bundle/ssh" "$TMP/bundle/keys" "$TMP/bundle/private"
gpg --export-secret-keys --armor "$KEYID" > "$TMP/bundle/gpg-secret.asc"
gpg --export-ownertrust > "$TMP/bundle/gpg-ownertrust.txt"
cp -a ~/.ssh/id_* "$TMP/bundle/ssh/" 2>/dev/null || true
cp -a ~/.ssh/config "$TMP/bundle/ssh/" 2>/dev/null || true
cp -a ~/keys/. "$TMP/bundle/keys/" 2>/dev/null || true
# arquivos privados listados (caminhos relativos ao $HOME) em ~/.dotfiles-private.list
[ -f ~/.dotfiles-private.list ] && tar -C ~ -h -cf - -T ~/.dotfiles-private.list | tar -C "$TMP/bundle/private" -xf -
tar -C "$TMP" -cf "$TMP/secrets.tar" bundle
FILE="$OUT/secrets-$(date +%Y%m%d).tar.gpg"
gpg --symmetric --cipher-algo AES256 --output "$FILE" "$TMP/secrets.tar"
chmod 600 "$FILE"
echo "Bundle criado: $FILE"
echo "Guarde a senha no gerenciador de senhas e copie o arquivo para um pendrive."
