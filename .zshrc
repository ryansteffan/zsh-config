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

# Set the prompt to use starship
if command -v starship >/dev/null 2>&1; then
  eval "$(starship init zsh)"
else
  # simple fallback prompt if startship is not found
  PROMPT="%n@%m [%~] # "
fi

# Sets PWD to $HOME when shell is created
cd $HOME

