# Set locale to Indian English
export LANG=en_IN.UTF-8
export LC_ALL=en_IN.UTF-8

# Editor used by CLI
export EDITOR="nvim"
export SUDO_EDITOR="$EDITOR"

# using neovim as manpager
export MANPAGER="nvim +Man! -c 'set modifiable noreadonly' -c 'set number relativenumber' -c 'normal gggqG' -c 'set nomodifiable readonly'"
export MANWIDTH=80

. "$HOME/.cargo/env"

# Vite+ bin (https://viteplus.dev)
. "/home/drinfinite/.config/vite-plus/env"
