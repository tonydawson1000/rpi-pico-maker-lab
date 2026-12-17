# rpi-pico-maker-lab

Raspberry Pi 4 and Raspberry Pi Pico H side projects: the Pi Hut maker advent calendars (12 Projects of Codemas,
Let it Glow) in MicroPython, and small projects where the Pi 4 talks to Picos over USB serial. A fun side project:
keep changes small and light.

## Layout

- `archive/2023-codemas/`: the hand-written 2023 originals. Never edit or reformat (hooks and ruff skip it).
- `codemas/`, `let-it-glow/`: one file or folder per calendar day.
- `projects/`: Pi 4 + Pico projects (the Pi does networking; the Pico H has no Wi-Fi).

## Rules

- Public repo: never commit Wi-Fi details, home IPs, VLAN details or keys. Private values go in git-ignored `secrets.py`.
- Git: never commit to `main`. Branch as `<type>/<short-desc>`. Conventional Commits with a **required scope** from:
  `codemas glow projects pi archive scripts docs claude repo ci deps changelog`. Lowercase imperative subject.
  Commits are SSH-signed. Never use `--no-verify`, `--no-gpg-sign` or force-push.
  Before opening or updating a PR: `make changelog TITLE="<pr title>"` and commit `CHANGELOG.md`. See `CONTRIBUTING.md`.
- MicroPython runs on the Pico: `machine`, `time`/`utime` and friends are fine; no CPython-only libraries in Pico code.
