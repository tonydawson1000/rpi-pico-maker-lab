# Evidence

Records from hardware checks, kept for reference.

| Date | Device | Check | Result | Record |
|---|---|---|---|---|
| 2026-12-17 | `maker-pi4` SD card: SanDisk Edge 32 GB microSDHC A1 | Wipe and health test with `sd-wipe-verify.sh` from `rpi-edge-cluster` (f3write + f3read) | **PASS**: 29.70 GB verified, 0 sectors lost | [Terminal output](sd-maker-pi4-20261217-180202-terminal.txt) |

The terminal output was copied from the run as Tony pasted it. The script's own `.log` file was not found on the Mac
afterwards; if it turns up, add it here beside the terminal output.
