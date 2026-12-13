# shellcheck shell=bash
# Linux specific stuff
if [[ "$(uname)" != "Linux" ]]; then
  return 0
fi

function pbcopy {
  xclip -selection clipboard
}

function pbpaste {
  xclip -selection clipboard -o
}
