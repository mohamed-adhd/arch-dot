# Arch Linux dotfiles

This repository contains the configuration files under `dots/.config` and the
local Git command wrapper under `dots/.local/bin`.

To copy them into your home directory on a fresh machine, run:

```bash
./apply.sh
```

The script copies configuration files, adds `~/.local/bin` to the shell path,
and seeds the local Git counters. It does not install packages. The `git`
wrapper records every `git push` invocation (including failed/offline attempts)
and successful `git commit` commands. Counts are stored in
`~/.local/state/arch-dot/git-push-count.json`.

The lock screen uses the bundled profile at
`dots/.config/quickshell/ii/assets/lock/mohamed.jpeg`. Edit
`dots/.config/arch-dot/commit-quotes.txt` to change the quotes shown for zero,
5–15, or more than 15 successful commits today. Each section accepts one quote
per line. Days with 1–4 commits show no quote.
