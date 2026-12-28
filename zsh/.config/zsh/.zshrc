#---------------------good initializations--------------------------
if [[ ! -d "${XDG_STATE_HOME:-$HOME/.local/state}/zsh" ]]; then
  mkdir -p "${XDG_STATE_HOME:-$HOME/.local/state}/zsh"
fi

if [[ ! -d "${XDG_CACHE_HOME:-$HOME/.cache}/zsh" ]]; then
  mkdir -p "${XDG_CACHE_HOME:-$HOME/.cache}/zsh"
fi

# ========================================================================
# history
# ========================================================================
HISTFILE="$XDG_STATE_HOME/zsh/history"
HISTSIZE=20000
SAVEHIST=$HISTSIZE

setopt APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_IGNORE_SPACE 
setopt HIST_EXPIRE_DUPS_FIRST
setopt HIST_FIND_NO_DUPS

# ========================================================================
# shell behaviour
# ========================================================================
setopt AUTOCD
setopt NOBEEP
setopt NUMERIC_GLOB_SORT

#--------------------- prompt ----------------------------------------- 
eval "$(oh-my-posh init zsh --config $HOME/.config/ohmyposh/defualt.toml)"


#--------------------- pluggins ---------------------------------- 

[[ -f "$ZDOTDIR/aliases.zsh" ]]  && source "$ZDOTDIR/aliases.zsh"
[[ -f "$ZDOTDIR/autocompletion.zsh" ]]  && source "$ZDOTDIR/autocompletion.zsh"
[[ -f "$ZDOTDIR/binding.zsh" ]]    && source "$ZDOTDIR/binding.zsh"
[[ -f "$ZDOTDIR/highlight.zsh" ]]  && source "$ZDOTDIR/highlight.zsh"

