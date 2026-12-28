if [[ -f /usr/share/zsh/plugins/zsh-vi-mode/zsh-vi-mode.plugin.zsh ]]; then
  ZVM_VI_ESCAPE_BINDKEY=jk
  ZVM_KEYTIMEOUT=0.15

  ZVM_CURSOR_STYLE_ENABLED=false

  # Update Oh My Posh variable & redraw prompt whenever Vi mode changes
  export POSH_VI_MODE="INS"
  function zvm_after_select_vi_mode() {
    case $ZVM_MODE in
      $ZVM_MODE_NORMAL)      export POSH_VI_MODE="NOR" ;;
      $ZVM_MODE_INSERT)      export POSH_VI_MODE="INS" ;;
      $ZVM_MODE_VISUAL)      export POSH_VI_MODE="VIS" ;;
      $ZVM_MODE_VISUAL_LINE) export POSH_VI_MODE="VIS" ;;
      $ZVM_MODE_REPLACE)     export POSH_VI_MODE="REP" ;;
    esac
    # Force Oh My Posh to re-render the active prompt immediately
    if (( $+functions[_omp_precmd] )); then
      _omp_precmd
      zle && zle reset-prompt
    fi
  }

  function zvm_after_init() {
    bindkey -M viins '^ ' autosuggest-accept
    bindkey -M viins '^P' up-line-or-history
    bindkey -M viins '^N' down-line-or-history
    bindkey -M vicmd '^P' up-line-or-history
    bindkey -M vicmd '^N' down-line-or-history

    autoload -Uz edit-command-line
    zle -N edit-command-line
    bindkey -M vicmd 'vv' edit-command-line
  }

  source /usr/share/zsh/plugins/zsh-vi-mode/zsh-vi-mode.plugin.zsh
fi

