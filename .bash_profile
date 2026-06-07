# .bash_profile

# Get the aliases and functions
[ -f $HOME/.bashrc ] && . $HOME/.bashrc

# Core defaults
export TERMINAL="alacritty"
export BROWSER="firefox"
export LAUNCHER="wmenu-run"
export MONITOR="htop"

# Standard editor (for git/system commands)
export EDITOR="vim"

# Editor for note-taking
export NOTES="$TERMINAL --option font.family='Luxi Mono' --command $EDITOR"

# aliases (for loggging in)
alias start="env LIBSEAT_BACKEND=logind river"
