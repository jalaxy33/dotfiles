# paths.fish -- add directories to PATH

# root of the shell configs
set -l __SHELL_DIR (path resolve (status dirname)/..)

# ==========================================
# OS Probe
# ==========================================

set -l __IS_ARCH false
$__SHELL_DIR/scripts/archbin/is_archlinux; and set -l __IS_ARCH true

# ==========================================
# Set Paths
# ==========================================

# shared with posix, so the lists cannot drift
# scripts/bin is not on PATH yet, so use the full path here
$__SHELL_DIR/scripts/bin/load_paths --shell fish "$__SHELL_DIR/paths.list" | source

# ==========================================
# Libraries
# ==========================================

# libtorch, archlinux only
if test "$__IS_ARCH" = true; and test -d /opt/libtorch
    set -gx LIBTORCH /opt/libtorch
    # LD_LIBRARY_PATH ends in PATH, so fish treats it as a list
    set -gx LD_LIBRARY_PATH "$LIBTORCH/lib" $LD_LIBRARY_PATH
    set -gx LIBTORCH_BYPASS_VERSION_CHECK 1
end
