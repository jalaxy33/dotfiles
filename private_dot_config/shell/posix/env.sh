#!/usr/bin/env bash
#
# env.sh -- environment variables
#

[[ -n ${__ENV_SH_LOADED:-} ]] && return 0
readonly __ENV_SH_LOADED=1

#======================================
# shared env
#======================================

# one file for both shells, so the lists cannot drift
eval "$(load_dotenv "$(dirname -- "${BASH_SOURCE[0]:-$0}")/../shared.env")"

#======================================
# .env
#======================================

# load ~/.env, silently when there is none
if [[ -f ~/.env ]]; then
  eval "$(load_dotenv)"
fi

#======================================
# manpager
#======================================

# after .env, since it is where EDITOR is set
# nvim defines :Man at startup; vim defines it only in the manpager plugin, and
# needs --not-a-term and "-" because the page arrives on stdin
case ${EDITOR:-} in
  *nvim*) export MANPAGER="$EDITOR +Man!" ;;
  *vim*)  export MANPAGER="$EDITOR +MANPAGER --not-a-term -" ;;
esac
