#!/usr/bin/env bash
# Render maker-pi4's cloud-init files from the templates, straight onto the flashed card's boot partition.
#
# Usage (macOS, after flashing Raspberry Pi OS Lite 64-bit with NO Imager customisation):
#   export PI_HOSTNAME=maker-pi4 PI_USER=tdawson
#   export PI_SSH_PUBKEY="$(cat ~/.ssh/id_ed25519_homelab.pub)"
#   export PI_PASSWORD_HASH='<from: openssl passwd -6>'      # console/sudo only
#   export PI_CONNECT_AUTH_KEY='<one-time key from connect.raspberrypi.com>'
#   export PI_WIFI_SSID='<IoT SSID>' PI_WIFI_PASSWORD='<IoT passphrase>'
#   pi/render-cloud-init.sh /Volumes/bootfs
#
# Values come from the environment only, so nothing private touches the repo. Needs envsubst (brew install gettext).
set -euo pipefail

DEST="${1:?usage: $0 <bootfs mount, e.g. /Volumes/bootfs>}"
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VARS='$PI_HOSTNAME $PI_USER $PI_SSH_PUBKEY $PI_PASSWORD_HASH $PI_CONNECT_AUTH_KEY $PI_WIFI_SSID $PI_WIFI_PASSWORD'

for v in $VARS; do
  name="${v#\$}"
  [[ -n "${!name:-}" ]] || { echo "ERROR: $name is not set" >&2; exit 1; }
done
[[ -d "$DEST" && -f "$DEST/config.txt" ]] || { echo "ERROR: $DEST doesn't look like a Pi boot partition (no config.txt)" >&2; exit 1; }
command -v envsubst >/dev/null || { echo "ERROR: envsubst not found (brew install gettext)" >&2; exit 1; }

# Only the listed variables are substituted, so $UNIT_SRC in user-data stays as written.
envsubst "$VARS" < "$HERE/cloud-init/user-data.template" > "$DEST/user-data"
envsubst "$VARS" < "$HERE/cloud-init/network-config.template" > "$DEST/network-config"
echo "Wrote $DEST/user-data and $DEST/network-config. Eject the card and boot the Pi."
