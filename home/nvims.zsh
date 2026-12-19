# nvims: escolhe a distro do nvim (NVIM_APPNAME) via fzf, ou direto: nvims <nome> [args]
# Cada distro fica isolada: ~/.config/<nome>, ~/.local/share/<nome>, state e cache.
nvims() {
  local app="$1"
  if [[ -n $app ]]; then shift; else
    local items=( ~/.config/nvim*(N/:t) )
    (( ${#items} )) || { echo "nenhuma distro em ~/.config/nvim*" >&2; return 1; }
    app=$(printf '%s\n' "${items[@]}" | fzf --prompt='nvim distro> ' --height=40% --reverse) || return 0
    [[ -z $app ]] && return 0
  fi
  [[ -d ~/.config/$app ]] || { echo "~/.config/$app não existe" >&2; return 1; }
  NVIM_APPNAME="$app" nvim "$@"
}
_nvims() { compadd -- ~/.config/nvim*(N/:t); }
compdef _nvims nvims 2>/dev/null
