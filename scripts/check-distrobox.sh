#!/usr/bin/env bash
# Compare upgrade targets against rootless Podman without upgrading containers.
set -Eeuo pipefail

expected=$(/usr/bin/podman ps -a --filter label=manager=distrobox --format '{{.Names}}' | sort)
actual=$(XDG_CONFIG_HOME="$PWD/dot_config" /usr/bin/distrobox-list --no-color |
    tail -n +2 | cut -d'|' -f2 | tr -d ' ' | sort)
diff -u <(echo "$expected") <(echo "$actual")
