# Path to Oh My Zsh installation
export ZSH="$HOME/.oh-my-zsh"

# Theme - Powerlevel10k
ZSH_THEME="powerlevel10k/powerlevel10k"

# zsh-completions setup (before sourcing oh-my-zsh)
fpath+=${ZSH_CUSTOM:-${ZSH:-~/.oh-my-zsh}/custom}/plugins/zsh-completions/src

# zsh-autosuggestions settings (before loading plugins)
ZSH_AUTOSUGGEST_STRATEGY=history
ZSH_AUTOSUGGEST_USE_ASYNC=false

# Plugins (order matters!)
plugins=(
  git
  docker
  docker-compose
  npm
  node
  python
  fzf
  zsh-completions
  zsh-autosuggestions
  zsh-autocomplete
  zsh-syntax-highlighting
)

# Load Oh My Zsh
source $ZSH/oh-my-zsh.sh

# History settings
export HISTFILE=/commandhistory/.zsh_history
export HISTSIZE=10000
export SAVEHIST=10000
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_VERIFY
setopt INC_APPEND_HISTORY

# fzf settings
export FZF_DEFAULT_OPTS='--height 40% --layout=reverse --border'
export FZF_DEFAULT_COMMAND='fdfind --type f --hidden --follow --exclude .git'

# Aliases
alias ls='eza --icons'
alias ll='eza --icons -l'
alias la='eza --icons -la'
alias tree='eza --tree --icons'
alias cat='batcat'

# Powerlevel10k configuration
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
