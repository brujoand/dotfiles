#!/usr/bin/env bash

PATH="/opt/homebrew/bin:/usr/local/bin:${PATH}"

brew update &>/dev/null
brew outdated --quiet >"${HOME}/.brew_upgrade"
