# .zshrc file with basic zsh config

# Ensure basic directories exist
mkdir -p "$HOME/.local/bin" "$HOME/.local/share" "$HOME/.cache/zsh"

# Add the local bin to the PATH
export PATH=$PATH:"$HOME/.local/bin/"

# Basic environment defaults
export EDITOR="${EDITOR:-nvim}"
export VISUAL="${VISUAL:-$EDITOR}"
export PAGER="${PAGER:-less}"

# History settings
HISTFILE="${HISTFILE:-$HOME/.local/share/zsh-history}"
HISTSIZE=10000
SAVEHIST=10000
setopt INC_APPEND_HISTORY     # write to history immediately
setopt SHARE_HISTORY          # share history across sessions
setopt HIST_IGNORE_DUPS
setopt HIST_REDUCE_BLANKS

# Convenient shell options
setopt AUTO_CD                # change dir by typing the dirname
setopt CORRECT                # allow command correction suggestions
setopt EXTENDED_GLOB
setopt globdots               # Allow for completion of dotfiles

# Set the shell to use emacs mode/binds
bindkey -e

# Load completion safely
autoload -Uz compinit
# If you haven't fixed permissions for completion directories, compinit will warn.
# Prefer fixing perms (compaudit) instead of compinit -u.
if ! compinit 2>/dev/null; then
  echo "compinit complained; attempting to fix insecure dirs..."
  compaudit | xargs -r chmod g-w,o-w
  autoload -Uz compinit && compinit
fi

# Enable menu selection and smarter matching
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'

# Source your modular files if present
[ -f "$ZDOTDIR/vars.sh" ] && source "$ZDOTDIR/vars.sh"
[ -f "$ZDOTDIR/alias.sh" ] && source "$ZDOTDIR/alias.sh"
[ -f "$ZDOTDIR/utils.sh" ] && source "$ZDOTDIR/utils.sh"

# Enable autosuggesion if installed
if [[ -f /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
  source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
else
  echo "zsh-autosuggestions not found, skipping."
  echo "You can install it from using: \`pacman -S zsh-autosuggestions\`"
fi

# Set the prompt to use starship
if command -v starship >/dev/null 2>&1; then
  eval "$(starship init zsh)"
else
  # simple fallback prompt if startship is not found
  PROMPT="%n@%m [%~] # "
fi

# Setup node version manager
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# Make sure the the SSH agent has been started
eval $(ssh-agent) >> /dev/null

# Setup tmux 
tmux_main_session="main"
if command -v tmux >/dev/null 2>&1; then
  # Start a new tmux session if not already inside one
  if [ -z "$TMUX" ]; then
    tmux attach -t $tmux_main_session || tmux new -s $tmux_main_session
  fi
else 
  echo "tmux not found, skipping tmux session setup."
fi

