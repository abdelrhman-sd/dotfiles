# .bash_profile

# Get the aliases and functions
[ -f $HOME/.bashrc ] && . $HOME/.bashrc

export PATH="$PATH:$HOME/.local/bin"

#RUST BINS
export PATH="$HOME/.cargo/bin:$PATH"

# GO BINS
export GOBIN="$HOME/.go/bin"
export PATH=$PATH:$GOBIN

export XDG_RUNTIME_DIR=/run/user/$(id -u)
export WAYLAND_DISPLAY=wayland-1

#Apps env vars
export MOZ_ENABLE_WAYLAND=1

exec start-hyprland
