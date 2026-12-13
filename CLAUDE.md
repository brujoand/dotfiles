# dotfiles

Personal bash environment: prompt, shell helpers ("cogs"), nvim and tmux config.
Installed by `install_dotfiles.bash`.

## Hard rules

- **Never push to `main`/`master`.** Feature branch + PR, always. Open the PR,
  report the URL, stop — **only the human merges.**
- **Conventional Commits** (`feat:`, `fix:`, `chore:`, …). Never hand-bump a version.
- **`pre-commit` is the gate.** Run `pre-commit run --files <changed>` before
  declaring a change done, and report the result.
- **`mise` provisions the toolchain** (`mise install`). New worktrees need `mise trust`.
- Plan every non-trivial task. If the plan fails, restart planning.

## Workflow

Default branch is `master`. CI (`ci.yml`) runs `pre-commit run --all-files` plus a
syntax check of the install script; `docker-publish.yml` builds and cosign-signs
an image on pushes to `master` and on a daily cron.

## Architecture

- `bashrc.bash` — the tracked shell entrypoint. `~/.bashrc` stays a local file
  with one `source .../bashrc.bash` line, so tools that append to `~/.bashrc`
  never touch the repo. Host-specific settings and secrets go in `~/.bash_private`.
- `cogs/` — sourced bash modules loaded by sbc, one per topic
- `bin/` — standalone scripts, linked into `~/bin`
- `config/` — each entry is linked into `~/.config/` (git, nvim, sbc, sbp)
- `dotfiles/` — each entry is linked into `$HOME` with a leading dot (gitrc,
  inputrc, hushlogin, tmux.conf.local, .hammerspoon)
- `packages/` — brew config, keyboard layouts, bootstrap

## Commands

```bash
mise install
bash -n install_dotfiles.bash          # what CI checks
pre-commit run --files <changed files>
pre-commit run --all-files
```

There is no test suite.

## Gotchas

- **There are no submodules.** nvim plugins are vim-plug managed: declared in
  `config/nvim/init.vim`, cloned at runtime into `config/nvim/plugged/`, which
  is gitignored. Third-party plugin code is never tracked in this repo.
- Git config lives in `config/git/config` (read via `~/.config/git/config`).
  `~/.gitconfig` is a local, untracked file: `git config --global` and
  `gh auth setup-git` write there. Never link it into the repo.
- Executable scripts (`bin/`, installers) use `#!/usr/bin/env bash` and
  `set -euo pipefail`. Sourced files (cogs, `*.conf`, `bashrc.bash`) have no
  shebang and no `set -e`; they start with `# shellcheck shell=bash`.
- Must work on Linux and macOS: no GNU-only flags (`stat -c`, `tac`,
  `find -printf`, `sed -i` without suffix) in cogs or scripts.
- pre-commit runs shellcheck, shfmt (`-s -i 2`) and `bash -n` on every shell file.
- Personal, untracked notes belong in `CLAUDE.local.md`, which is gitignored.
