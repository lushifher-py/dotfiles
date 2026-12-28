# --- Coreutils & Color ---
alias ls='ls --color=auto --group-directories-first'
alias ll='ls -lh --color=auto --group-directories-first'
alias la='ls -lAh --color=auto --group-directories-first'
alias grep='grep --color=auto'
alias diff='diff --color=auto'

# --- Navigation & File Safety ---
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias cp='cp -iv'
alias mv='mv -iv'
alias rm='rm -Iv'
alias mkdir='mkdir -pv'

# --- arch/pacman ---
alias pac='sudo pacman -S'
alias pacu='sudo pacman -Syu'
alias pacr='sudo pacman -Rns'
alias pacs='pacman -Ss'
alias pacq='pacman -Q'
alias orphans='pacman -Qtdq'

# --- Editor, Shell & Config Shortcuts ---
alias v='nvim'
alias sv='sudoedit'
alias reload='exec zsh'
alias zshrc='$EDITOR "$ZDOTDIR/.zshrc"'
alias hyprconf='$EDITOR "${XDG_CONFIG_HOME:-$HOME/.config}/hypr/hyprland.lua"'
