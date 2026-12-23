#!/usr/bin/env bash
#
# paths.sh -- add directories to PATH
#

[[ -n ${__PATHS_SH_LOADED:-} ]] && return 0
readonly __PATHS_SH_LOADED=1

# root of the shell configs: reused when the caller already set it
__SHELL_DIR=${__SHELL_DIR:-$(cd -- "$(dirname -- "${BASH_SOURCE[0]:-$0}")/.." && pwd -P)}

# ==========================================
# OS Probe
# ==========================================

__IS_ARCH=false
"$__SHELL_DIR/scripts/archbin/is_archlinux" && __IS_ARCH=true

# ==========================================
# Set Paths
# ==========================================

# shared with fish, so the lists cannot drift
# scripts/bin is not on PATH yet, so use the full path here
eval "$("$__SHELL_DIR/scripts/bin/load_paths" "$__SHELL_DIR/paths.list")"

# ==========================================
# Libraries
# ==========================================

# libtorch, archlinux only
if [[ $__IS_ARCH == true && -d /opt/libtorch ]]; then
  export LIBTORCH="/opt/libtorch"
  export LD_LIBRARY_PATH="$LIBTORCH/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
  export LIBTORCH_BYPASS_VERSION_CHECK="1"
fi

# ==========================================
# clean
# ==========================================

unset __IS_ARCH
