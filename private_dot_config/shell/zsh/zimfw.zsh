#!/usr/bin/env zsh
#
# zimfw.zsh -- zimfw setup: which script to use, activation
#
# Exit status: 0 when zimfw got loaded, 1 when it is not installed.

#======================================
# functions
#======================================

activate_zimfw() {
  local __script="" __candidate __zimrc
  # the pacman zimfw.zsh reads ZIM_HOME from the environment, not from a local
  export ZIM_HOME=${ZIM_HOME:-${ZDOTDIR:-${HOME}}/.zim}
  __zimrc=${ZIM_CONFIG_FILE:-${ZDOTDIR:-${HOME}}/.zimrc}

  # homebrew zimfw first, then the system one
  for __candidate in \
    "/home/linuxbrew/.linuxbrew/opt/zimfw/share/zimfw.zsh" \
    "/usr/share/zimfw/zimfw.zsh"; do
    if [[ -f $__candidate ]]; then
      __script=$__candidate
      break
    fi
  done
  [[ -n $__script ]] || return

  [[ -f $__zimrc ]] || echo "Warning: $__zimrc not exist!"

  # install missing modules and update ${ZIM_HOME}/init.zsh when outdated
  # a failed install must propagate, so init.zsh falls back to compinit+starship
  if [[ ! ${ZIM_HOME}/init.zsh -nt $__zimrc ]]; then
    source "$__script" init || return
  fi

  # initialize modules
  source "${ZIM_HOME}/init.zsh" || return

  # modules configuration
  ZSH_AUTOSUGGEST_MANUAL_REBIND=1
}

# 0 when zimfw is loaded, so init.zsh can fall back to starship
# the sourced zimfw.zsh defines the zimfw function even when it fails, so its
# status decides whether init succeeded; the function alone does not
if ! activate_zimfw || ! whence -w zimfw &>/dev/null; then
  unset -f activate_zimfw
  return 1
fi
unset -f activate_zimfw
