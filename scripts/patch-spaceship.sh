#!/usr/bin/env bash
# Faz o spaceship mostrar a versão do Docker também com compose.y*ml e Dockerfile.* (o padrão só
# reconhece Dockerfile e docker-compose.y*ml). Idempotente; reaplicar após atualizar o tema.
set -euo pipefail
F="${1:-$HOME/.oh-my-zsh/custom/themes/spaceship-prompt/sections/docker.zsh}"
[ -f "$F" ] || { echo "spaceship não encontrado: $F"; exit 0; }
grep -q "'compose.y\*ml'" "$F" && { echo "spaceship docker: já ajustado"; exit 0; }
cp -n "$F" "$F.orig"
sed -i "s|local docker_project_globs=('Dockerfile' '.devcontainer/Dockerfile' 'docker-compose.y\*ml')|local docker_project_globs=('Dockerfile' 'Dockerfile.*' '.devcontainer/Dockerfile' 'docker-compose*.y*ml' 'compose.y*ml')|" "$F"
grep -q "'compose.y\*ml'" "$F" && echo "spaceship docker: ajustado" || { echo "falha ao ajustar (tema mudou?)"; exit 1; }
