# shellcheck shell=bash

function set_active_jdk() { # set the active jdk with param eg 1.8 (macOS)
  if [[ ! -x /usr/libexec/java_home ]]; then
    echo "set_active_jdk requires /usr/libexec/java_home (macOS)" >&2
    return 1
  fi
  JAVA_HOME=$(/usr/libexec/java_home -v "${1:-1.8}") || return 1
  PATH=$JAVA_HOME/bin:$PATH
  export JAVA_HOME
  export PATH
}
