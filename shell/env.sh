export STARSHIP_CONFIG=~/.config/starship/starship.toml

# pnpm
export PNPM_HOME="/home/naparajith/.local/share/mise/installs/node/22.14.0/bin/pnpm"
case ":$PATH:" in
*":$PNPM_HOME:"*) ;;
*) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

# export ZELLIJ_AUTO_EXIT=true

# man pages
if command -v nvim >/dev/null 2>&1; then
  export EDITOR='nvim'
  export SUDOEDITOR="$EDITOR"
  # export MANPAGER='nvim +Man! "+set number relativenumber"'
  # export MANWIDTH=80
fi

# cargo
# . "$HOME/.cargo/env"
# cargo end

# Created by `pipx` on 2025-05-04 17:53:10
export PATH="$PATH:/home/naparajith/.local/bin"

# bun
export PATH="$HOME/.cache/.bun/bin:$PATH"
# bun end
