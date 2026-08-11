# ---------- history ----------
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt SHARE_HISTORY HIST_IGNORE_ALL_DUPS HIST_IGNORE_SPACE HIST_REDUCE_BLANKS

# ---------- behaviour ----------
setopt NULL_GLOB              # non-matching globs vanish instead of erroring
setopt AUTO_CD INTERACTIVE_COMMENTS
unset zle_bracketed_paste     # fixes ^[[200~ on paste

# ---------- completion ----------
autoload -Uz compinit && compinit
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' menu select

# ---------- keys ----------
bindkey -e
bindkey '^[[A' history-search-backward
bindkey '^[[B' history-search-forward
bindkey '^[[1;5C' forward-word
bindkey '^[[1;5D' backward-word

# ---------- node (lazy — nvm adds ~1s to startup otherwise) ----------
export NVM_DIR="$HOME/.nvm"
nvm() { unset -f nvm node npm npx; . "$NVM_DIR/nvm.sh"; nvm "$@"; }
node() { unset -f nvm node npm npx; . "$NVM_DIR/nvm.sh"; node "$@"; }
npm()  { unset -f nvm node npm npx; . "$NVM_DIR/nvm.sh"; npm "$@"; }
npx()  { unset -f nvm node npm npx; . "$NVM_DIR/nvm.sh"; npx "$@"; }

# ---------- aliases ----------
alias bat='batcat'            # Debian renames these
alias fd='fdfind'
alias ls='eza --group-directories-first'
alias ll='eza -lh --git --group-directories-first'
alias la='eza -lah --git --group-directories-first'
alias tree='eza --tree --level=2'
alias grep='grep --color=auto'
alias dc='docker compose'
alias k='kubectl'

# ---------- path ----------
export PATH="$HOME/.local/bin:$PATH"
export EDITOR=nano

# ---------- prompt ----------
eval "$(starship init zsh)"
