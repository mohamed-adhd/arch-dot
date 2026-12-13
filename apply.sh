#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
mkdir -p "$HOME/.config"
cp -a "$repo_dir/dots/.config/." "$HOME/.config/"
mkdir -p "$HOME/.local/bin"
cp -a "$repo_dir/dots/.local/bin/." "$HOME/.local/bin/"
if ! grep -q 'arch-dot local git wrapper path' "$HOME/.bashrc" 2>/dev/null; then
    cat >> "$HOME/.bashrc" <<'BASHRC'

# arch-dot local git wrapper path
export PATH="$HOME/.local/bin:$PATH"
BASHRC
fi
if [[ -f "$HOME/.zshrc" ]] && ! grep -q 'arch-dot zsh startup' "$HOME/.zshrc"; then
    cat >> "$HOME/.zshrc" <<'ZSHRC'

# arch-dot zsh startup
source "$HOME/.config/zshrc.d/dots-hyprland.zsh"
ZSHRC
fi
bash "$HOME/.config/arch-dot/scripts/track-git-push.sh" --init
printf 'Copied dotfiles into %s/.config\n' "$HOME"
