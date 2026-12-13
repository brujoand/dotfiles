# shellcheck shell=bash

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_DIR="${SRC_DIR:-${DOTFILES%/*}}"
export DOTFILES SRC_DIR

[[ -f ${HOME}/.bash_private ]] && source "${HOME}/.bash_private"

[[ ":${PATH}:" == *":${HOME}/.local/bin:"* ]] || PATH="${HOME}/.local/bin:${PATH}"

if command -v mise &>/dev/null; then
  eval "$(mise activate bash --shims)"
fi

SBC_PATH="${SRC_DIR}/sbc"
[[ -f ${SBC_PATH}/sbc.bash ]] && source "${SBC_PATH}/sbc.bash"

SBP_PATH="${SRC_DIR}/sbp"
[[ -f ${SBP_PATH}/sbp.bash ]] && source "${SBP_PATH}/sbp.bash"
