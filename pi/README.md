# maker-pi4

The Raspberry Pi 4 that drives the Picos.

| Item | Value |
|---|---|
| Hardware | Raspberry Pi 4B rev 1.4, 8 GB, in a Flirc case |
| SD card | SanDisk Edge 32 GB microSDHC A1 (wipe test PASS, see `evidence/`) |
| OS | Raspberry Pi OS 13 (Trixie) Lite 64-bit |
| Hostname / user | `maker-pi4` / `tdawson` |
| Network | Wi-Fi on the IoT network, never the edge cluster's VLAN |
| Access | SSH by public key only (homelab key); Raspberry Pi Connect |

## Rebuild

First-boot settings are in `cloud-init/` as templates. Raspberry Pi Imager 2 writes the same files when you use its
customisation screen; these are those files with every private value replaced by a `${PLACEHOLDER}`.

1. Wipe and test the card: `scripts/sd-wipe-verify.sh diskN maker-pi4` in `rpi-edge-cluster`.
2. Flash Raspberry Pi OS Lite 64-bit with Imager, **without** customisation (or use Imager's customisation and skip step 3).
3. Set the variables and run `pi/render-cloud-init.sh /Volumes/bootfs` (usage at the top of the script).
4. Eject, boot, then `ssh tdawson@maker-pi4`.

Never commit rendered files: they hold the Wi-Fi passphrase, the password hash and the Connect auth key.
