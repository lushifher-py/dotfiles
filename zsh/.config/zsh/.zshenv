#----------------------base dirs------------------------------
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_DATA_HOME="$HOME/.local/share/"
export XDG_STATE_HOME="$HOME/.local/state/"


#----------------------editors---------------------------------- 
export EDITOR="nvim"
export VISUAL="nvim"


#-----------------------GPG editors----------------------------------
export GPG_TTY=$(tty)

#-----------------------paths---------------------------------------- 
#all personal paths go here
typeset -U path PATH
path=("$HOME/.local/bin" $path)
export PATH
