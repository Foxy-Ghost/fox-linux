#!/usr/bin/env bash
# Fox Linux profile snippet (system-wide)
# Install to /etc/profile.d/fox.sh

export LANG=pt_BR.UTF-8
export LANGUAGE=pt_BR:pt:en
export LC_ALL=pt_BR.UTF-8

# Default editor
if command -v nano >/dev/null 2>&1; then
  export EDITOR=nano
  export VISUAL=nano
fi

# Fox identity
export FOX_LINUX=1
export FOX_VERSION="0.1.0-dev"
