# shellcheck shell=bash

alias public_ip='curl -fsS https://ifconfig.io'                                                       # Whats my public ip?
alias url_encode='python3 -c "import sys, urllib.parse; print(urllib.parse.quote_plus(sys.argv[1]))"' # Urlencode a string

function local_ip() { # Whats my local ip?
  if command -v ip &>/dev/null; then
    ip -4 -o addr show scope global | awk '{print $4}' | cut -d / -f 1
  else
    ifconfig | sed -En 's/127.0.0.1//;s/.*inet (addr:)?(([0-9]*\.){3}[0-9]*).*/\2/p'
  fi
}
