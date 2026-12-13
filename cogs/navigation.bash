# shellcheck shell=bash

alias dirstat='find . -type f -not -path ".git/*" | sed "s/.*\.\(.*\)/\1/p" | grep -v "/" | sort | uniq -c | sort' # Show most common files in dir
alias top15='cut -d " " -f 1 ~/.bash_history | sort | uniq -c | sort -n |  sed "s/^ *[0-9]* //" | tail -n 15'      # Show your top 15 bash commands

_SRC_MAX_DEPTH="${_SRC_MAX_DEPTH:-5}"

function b() { # cd to a folder in current path
  if ! command -v fzf >/dev/null 2>&1; then
    echo "fzf is required but not installed"
    return 1
  fi

  local dir
  dir=$(_b | fzf)
  if [[ -n $dir ]]; then
    cd "${dir}" || return 1
  fi
}

function _b() { # list parent paths of the current path, root first
  local path=${PWD%/*}
  local paths=()
  while [[ $path ]]; do
    paths=("$path" "${paths[@]}")
    path=${path%/*}
  done
  [[ ${#paths[@]} -gt 0 ]] && printf '%s\n' "${paths[@]}"
}

function backto() { # Go back to folder in path
  local path=${PWD%/*}
  while [[ $path ]]; do
    if [[ ${path##*/} == "$1" ]]; then
      cd "$path" || return 1
      break
    else
      path=${path%/*}
    fi
  done
}

function _backto() { # completion for backto
  local cur dir all
  _get_comp_words_by_ref cur
  all=$(cut -c 2- <<<"${PWD%/*}" | tr '/' '\n')
  if [[ -z $cur ]]; then
    mapfile -t COMPREPLY < <(compgen -W "$all")
  else
    mapfile -t COMPREPLY < <(grep -i "^${cur}" <<<"$all" | sort -u)
  fi
}
complete -o nospace -F _backto backto

function s() { # use fzf to cd into src dir
  if ! command -v fzf >/dev/null 2>&1; then
    echo "fzf is required but not installed"
    return 1
  fi

  if [[ -z $SRC_DIR ]]; then
    echo "SRC_DIR environment variable is not set"
    return 1
  fi

  search_dir="$SRC_DIR"
  git_dirs=$(find "$SRC_DIR" -maxdepth "$_SRC_MAX_DEPTH" -type d -name ".git" -exec dirname {} \; | sed "s|$SRC_DIR||")
  result=$(fzf --border --height 20 <<<"$git_dirs")
  dir="${search_dir}/${result}"

  if [[ -d $dir ]]; then
    cd "$dir" || echo "Could not enter path ${dir}"
  fi
}

function src() { # cd into $SRC
  if [[ -z $SRC_DIR ]]; then
    echo "SRC_DIR environment variable is not set"
    return 1
  fi
  cd "$SRC_DIR/$1" || return 1
}

function _src() { # completion for src
  local cur dir

  _get_comp_words_by_ref cur
  dir=$SRC_DIR/

  if [[ $dir != "${cur:0:${#dir}}" ]]; then
    cur=${dir}${cur}
  fi

  mapfile -t COMPREPLY < <(compgen -d -- "$cur")
  COMPREPLY=("${COMPREPLY[@]#"$dir"}")
}
complete -o nospace -S "/" -F _src src
