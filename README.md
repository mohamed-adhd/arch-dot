# Arch Linux dotfiles

This repository contains the configuration files under `dots/.config` and the
local Git command wrapper under `dots/.local/bin`.

To copy them into your home directory on a fresh machine, run:

```bash
./apply.sh
```

The script copies configuration files, adds `~/.local/bin` to Bash, Fish, and
Zsh paths, and seeds the local push-command counter. It does not install
packages. The `git` wrapper records each `git push` invocation before calling
the system Git binary, including attempts that fail offline. Counts are stored
in `~/.local/state/arch-dot/git-push-count.json`.
