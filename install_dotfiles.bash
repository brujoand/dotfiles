#!/usr/bin/env bash

set -euo pipefail
shopt -s dotglob nullglob

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_DIR="${SRC_DIR:-$(cd "${DOTFILES}/.." && pwd)}"
CONFIG_DIR="${XDG_CONFIG_HOME:-${HOME}/.config}"
TIMESTAMP="$(date +%Y%m%d%H%M%S)"

trap 'echo "install failed at line ${LINENO}: ${BASH_COMMAND}" >&2' ERR

function backup {
  local path="$1"
  echo "Backing up ${path} to ${path}.backup.${TIMESTAMP}"
  mv "$path" "${path}.backup.${TIMESTAMP}"
}

function ensure_symlink {
  local source="$1"
  local target="$2"

  if [[ -L $target ]]; then
    [[ "$(readlink "$target")" == "$source" ]] && return 0
    rm "$target"
  elif [[ -e $target ]]; then
    backup "$target"
  fi

  echo "Linking ${target} -> ${source}"
  ln -s "$source" "$target"
}

function link_entries {
  local source_dir="${DOTFILES}/$1"
  local target_dir="$2"
  local prefix="${3:-}"
  local entry name

  mkdir -p "$target_dir"
  for entry in "$source_dir"/*; do
    name="${entry##*/}"
    [[ $name == .gitignore ]] && continue
    ensure_symlink "$entry" "${target_dir}/${prefix}${name#.}"
  done
}

function ensure_line {
  local file="$1"
  local line="$2"

  touch "$file"
  grep -qxF -- "$line" "$file" || printf '%s\n' "$line" >>"$file"
}

function migrate_gitconfig {
  local gitconfig="${HOME}/.gitconfig"

  if [[ -L $gitconfig && "$(readlink "$gitconfig")" == "${DOTFILES}"/* ]]; then
    echo "Replacing ${gitconfig} symlink with a local file"
    rm "$gitconfig"
  fi
  touch "$gitconfig"
}

function fetch_from_git {
  local repo_name="$1"
  local repo_location="${SRC_DIR}/${repo_name}"

  if [[ -d $repo_location ]]; then
    echo "${repo_location} already exists"
  else
    git clone "https://github.com/brujoand/${repo_name}.git" "$repo_location"
  fi
}

mkdir -p "${HOME}/bin" "${HOME}/opt"

link_entries config "$CONFIG_DIR"
link_entries dotfiles "$HOME" '.'
link_entries bin "${HOME}/bin"

migrate_gitconfig

fetch_from_git sbc
fetch_from_git sbp

ensure_line "${HOME}/.bashrc" "source ${DOTFILES}/bashrc.bash"
ensure_line "${HOME}/.bash_profile" "[[ -f ~/.bashrc ]] && source ~/.bashrc"

echo "Done. Reload the shell for changes to take effect."
