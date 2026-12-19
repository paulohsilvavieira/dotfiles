
# macOS: Homebrew no PATH
[[ "$OSTYPE" == darwin* ]] && [[ -x /opt/homebrew/bin/brew ]] && eval "$(/opt/homebrew/bin/brew shellenv)"

export ZSH="$HOME/.oh-my-zsh"

source "$HOME/.oh-my-zsh/custom/themes/spaceship-prompt/spaceship.zsh"



ZSH_THEME="spaceship"

SPACESHIP_PROMPT_ORDER=(
  # time          # Time stampts section
  # user          # Username section
  dir           # Current directory section
  git           # Git section (git_branch + git_status)
  # exec_time
  # php
  # jobs
  # rust
  node          # Node.js section
  aws_env       # AWS_ENV custom section

  # ruby          # Ruby section
  # xcode         # Xcode section
  # swift         # Swift section
  # golang        # Go section
  docker        # Docker section
  # venv          # virtualenv section
  # pyenv         # Pyenv section
  # conda
  line_sep      # Line break
  char          # Prompt character

)


SPACESHIP_GIT_BRANCH_PREFIX="(" 
SPACESHIP_GIT_BRANCH_SUFFIX=")"


SPACESHIP_USER_SHOW=always
SPACESHIP_PROMPT_ADD_NEWLINE=false
SPACESHIP_CHAR_SUFFIX=""
SPACESHIP_TIME_SHOW=true
SPACESHIP_TIME_COLOR=yellow

SPACESHIP_HOST_SHOW=always
SPACESHIP_HOST_PREFIX="at "
SPACESHIP_HOST_SUFFIX=" "

# Custom section: shows the current AWS_ENV (set via `awsenv local|prod`) next to the host
spaceship_aws_env() {
  [[ -n "$AWS_ENV" ]] || return
  spaceship::section --color blue --prefix "aws(" --suffix ") " "$AWS_ENV"
}


SPACESHIP_NODE_PREFIX="node("
SPACESHIP_NODE_SYMBOL=""
SPACESHIP_NODE_SUFFIX=") "



SPACESHIP_DOCKER_PREFIX="docker("
SPACESHIP_DOCKER_SYMBOL=""
SPACESHIP_DOCKER_SUFFIX=") "


plugins=(git)

source $ZSH/oh-my-zsh.sh



### Added by Zinit's installer
if [[ ! -f $HOME/.local/share/zinit/zinit.git/zinit.zsh ]]; then
    print -P "%F{33} %F{220}Installing %F{33}ZDHARMA-CONTINUUM%F{220} Initiative Plugin Manager (%F{33}zdharma-continuum/zinit%F{220})…%f"
    command mkdir -p "$HOME/.local/share/zinit" && command chmod g-rwX "$HOME/.local/share/zinit"
    command git clone https://github.com/zdharma-continuum/zinit "$HOME/.local/share/zinit/zinit.git" && \
        print -P "%F{33} %F{34}Installation successful.%f%b" || \
        print -P "%F{160} The clone has failed.%f%b"
fi

source "$HOME/.local/share/zinit/zinit.git/zinit.zsh"
autoload -Uz _zinit
(( ${+_comps} )) && _comps[zinit]=_zinit
### End of Zinit's installer chunk



zinit light zdharma-continuum/fast-syntax-highlighting
zinit light zsh-users/zsh-autosuggestions
zinit light zsh-users/zsh-completions




export PATH="$HOME/.local/bin:$PATH"



export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion


if [[ "$OSTYPE" == linux* ]]; then
  [[ -d /opt/nvim-linux-x86_64/bin ]] && export PATH="$PATH:/opt/nvim-linux-x86_64/bin"
  [[ -d /usr/lib/jvm/java-openjdk ]] && export JAVA_HOME=/usr/lib/jvm/java-openjdk
fi
if [[ "$OSTYPE" == darwin* ]] && command -v /usr/libexec/java_home >/dev/null; then
  export JAVA_HOME="$(/usr/libexec/java_home 2>/dev/null)"
fi
[[ -n "$JAVA_HOME" ]] && export PATH=$PATH:$JAVA_HOME/bin
export PATH="$PATH:$HOME/bin"




if [[ "$OSTYPE" == darwin* ]]; then
  export ANDROID_HOME=$HOME/Library/Android/sdk
else
  export ANDROID_HOME=$HOME/Android/Sdk
fi
export ANDROID_SDK_ROOT=$ANDROID_HOME
export PATH=$PATH:$ANDROID_HOME/cmdline-tools/latest/bin
export PATH=$PATH:$ANDROID_HOME/platform-tools

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh


# opencode
export PATH="$HOME/.opencode/bin:$PATH"
export PATH="$HOME/.dotnet:$PATH"

autoload -U +X bashcompinit && bashcompinit
if command -v terraform >/dev/null; then
  complete -o nospace -C "$(command -v terraform)" terraform
fi

export AWS_ENV="local"

awsenv() {
    case "$1" in
        local)
            export AWS_PROFILE=ministack
            export AWS_ENDPOINT_URL=http://localhost:4566
            export AWS_ENV="local"

            echo "MiniStack Actived"
            ;;
        prod)
            export AWS_PROFILE=aws
            export AWS_ENV="Prod"

            unset AWS_ENDPOINT_URL
            echo "AWS Real"
            ;;
        *)
            echo "Uso: awsenv {local|prod}"
            return 1

            ;;
    esac
    echo "AWS Environment: $AWS_ENV"

}



# Android Studio path for Capacitor (packages/app cap:open:android)
if [[ "$OSTYPE" == darwin* ]]; then
  export CAPACITOR_ANDROID_STUDIO_PATH="/Applications/Android Studio.app"
else
  export CAPACITOR_ANDROID_STUDIO_PATH="$HOME/android-studio/bin/studio.sh"
fi

# The next line updates PATH for the Google Cloud SDK.
if [ -f "$HOME/google-cloud-sdk/path.zsh.inc" ]; then . "$HOME/google-cloud-sdk/path.zsh.inc"; fi

# The next line enables shell command completion for gcloud.
if [ -f "$HOME/google-cloud-sdk/completion.zsh.inc" ]; then . "$HOME/google-cloud-sdk/completion.zsh.inc"; fi

# scrcpy: força backend X11 para janela decorada (minimizar/fechar) no GNOME/Wayland
# scrcpy-pick permite escolher o dispositivo quando há mais de um conectado no adb
command -v scrcpy-pick >/dev/null && alias scrcpy='scrcpy-pick'


alias claude-work='CLAUDE_CONFIG_DIR=$HOME/.claude-work claude'

# Claude Code: conta de trabalho automaticamente dentro de $CLAUDE_WORK_PATH (definido em ~/.zshrc.local)
claude() {
  if [[ -n "$CLAUDE_WORK_PATH" && -z "$CLAUDE_CONFIG_DIR" && "$PWD/" == "$CLAUDE_WORK_PATH"* ]]; then
    CLAUDE_CONFIG_DIR="$HOME/.claude-work" command claude "$@"
  else
    command claude "$@"
  fi
}

# tmux: escolhe a sessão para anexar via fzf (ou direto: ta <nome>)
ta() {
  local target="$1"
  if [[ -z $target ]]; then
    local n=$(tmux list-sessions 2>/dev/null | wc -l)
    (( n == 0 )) && { echo "nenhuma sessão tmux" >&2; return 1; }
    if (( n == 1 )); then
      target=$(tmux list-sessions -F '#{session_name}')
    else
      target=$(tmux list-sessions -F '#{session_name}	#{session_windows} janelas#{?session_attached, (anexada),}' \
        | fzf --prompt='tmux> ' --height=40% --reverse --delimiter=$'\t' --with-nth=1.. \
        | cut -f1)
      [[ -z $target ]] && return 0
    fi
  fi
  if [[ -n $TMUX ]]; then tmux switch-client -t "$target"; else tmux attach -t "$target"; fi
}

# distros do nvim (NVIM_APPNAME)
[[ -f "$HOME/dotfiles/home/nvims.zsh" ]] && source "$HOME/dotfiles/home/nvims.zsh"

# overrides locais/privados (não versionado)
[[ -f "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"
