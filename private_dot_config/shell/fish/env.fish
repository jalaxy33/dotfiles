# env.fish -- environment variables

#======================================
# shared env
#======================================

# one file for both shells, so the lists cannot drift
load_dotenv --shell fish (path resolve (status dirname)/..)/shared.env | source

#======================================
# .env
#======================================

# load ~/.env, silently when there is none
if test -f ~/.env
    load_dotenv --shell fish | source
end

#======================================
# manpager
#======================================

# after .env, since it is where EDITOR is set
# nvim defines :Man at startup; vim defines it only in the manpager plugin, and
# needs --not-a-term and "-" because the page arrives on stdin
if set -q EDITOR[1]
    if string match -q -- '*nvim*' $EDITOR
        set -x MANPAGER "$EDITOR +Man!"
    else if string match -q -- '*vim*' $EDITOR
        set -x MANPAGER "$EDITOR +MANPAGER --not-a-term -"
    end
end
