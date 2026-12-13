# shellcheck shell=bash
# shellcheck disable=SC2034

# export all variables
set -a

taps=()

packages=(
  ack
  autoconf
  automake
  bash
  bash-completion@2
  bat
  coreutils
  cowsay
  curl
  dateutils
  fd
  findutils
  fzf
  gettext
  git
  gnupg
  gnutls
  go
  gradle
  httpie
  jq
  lua
  moreutils
  neovim
  nmap
  node
  openssh
  openssl
  perl
  python
  ruby
  sbt
  shellcheck
  shfmt
  socat
  sox
  speedtest-cli
  ssh-copy-id
  telnet
  terminal-notifier
  tldr
  tmux
  tree
  unrar
  vim
  wget
  wtf
  xz
  yarn
  z
)

casks=(
  1password
  alfred
  bartender
  caffeine
  dash
  firefox
  gimp
  hammerspoon
  java
  karabiner-elements
  kitty
  little-snitch
  qbserve
  rescuetime
  slack
  spotify
  ubersicht
  virtualbox
)

set +a
