#!/bin/bash

set -e

if [ -f "$HOME/.profile" ] ; then
    . "$HOME/.profile"
fi

if [ -d "$HOME/.nvm" ]; then
    export NVM_DIR="$HOME/.nvm"
    [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
    [ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"
fi

if [ -n "$EXTRA_PATH" ]; then
    export PATH="$EXTRA_PATH:$PATH"
fi

if [ "$USE_DBUS" = "true" ] || [ "$USE_DBUS" = "1" ]; then
    if command -v dbus-run-session >/dev/null 2>&1; then
        exec dbus-run-session -- "$@"
    else
        echo "Warning: USE_DBUS is enabled, but dbus-run-session is not installed. Falling back to direct execution." >&2
    fi
fi

exec "$@"
