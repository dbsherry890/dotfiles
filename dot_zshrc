## Powerlevel10k prompt
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

## Base PATH 
export PATH="$HOME/bin:/usr/local/bin:$PATH"

## CDPATH 
export CDPATH="$HOME"
export CDPATH="$CDPATH:$HOME/1_Projects/"

## Oh My Zsh
export ZSH="$HOME/.oh-my-zsh"
source $ZSH/oh-my-zsh.sh

zstyle ':omz:update' mode auto
zstyle ':omz:update' frequency 30

ENABLE_CORRECTION="true"
export EDITOR='nvim'

setopt correctall

## Homebrew
# Sets PATH, MANPATH, INFOPATH
eval "$(/opt/homebrew/bin/brew shellenv)"

# Add additional Homebrew tools if needed
extra_brew_bins=(
  # "/opt/homebrew/opt/openjdk/bin"
  "/opt/homebrew/opt/libpq/bin"
)
for dir in "${extra_brew_bins[@]}"; do
  [[ -d "$dir" ]] && PATH="$dir:$PATH"
done

## Local environment variables
[[ -f "$HOME/.local/bin/env" ]] && . "$HOME/.local/bin/env"

## Powerlevel10k theme
source /opt/homebrew/share/powerlevel10k/powerlevel10k.zsh-theme
[[ -f ~/.p10k.zsh ]] && source ~/.p10k.zsh

## Plugins
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

## fzf 
source <(fzf --zsh)
export FZF_DEFAULT_OPTS='--height 40% --tmux bottom,60% --layout reverse --border top'

## Go 
export GOPATH="$HOME/go"
export PATH="$PATH:/usr/local/go/bin:$GOPATH/bin"

## Postgresql
export PATH="/opt/homebrew/opt/postgresql@18/bin:$PATH"

## Shared base (env, pagers, aliases, C helpers)
[[ -f "$HOME/.shellrc" ]] && source "$HOME/.shellrc"

alias hl='rg --passthru'

# Untracked per-machine overrides
[[ -f ~/.localrc ]] && source ~/.localrc
[[ -f ~/.aliases ]] && source ~/.aliases

# #  -- K8s --
source <(kubectl completion zsh)
export PATH="$(brew --prefix)/opt/postgresql@18/bin:$PATH"
