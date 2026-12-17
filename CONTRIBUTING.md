# Contributing

How changes get to `main`. This is a **public** repository: read [Secrets](#secrets-public-repo) before your first commit.
The workflow works from macOS, Linux and Windows (WSL2).

## One-time setup

1. Tools: `pre-commit`, `git-cliff`, and optionally the `gh` CLI (macOS: `brew install pre-commit git-cliff gh`).
   For the Picos: `pipx install mpremote`.
2. Git identity: commit as your GitHub **noreply** address (`<id>+<user>@users.noreply.github.com`), never a personal email.
3. Signed commits: SSH signing (`gpg.format=ssh`, `commit.gpgsign=true`), with the public key registered on GitHub as a
   **signing** key. `main` rejects unsigned commits.
4. In the repo: `make hooks`. This installs the `pre-commit` and `commit-msg` hooks.

## The flow

```bash
git switch -c feat/codemas-day-04                            # <type>/<short-desc>
# ...change, commit as often as you like (each commit message is checked)...
git commit -m "feat(codemas): add day 4 potentiometer"

make lint                                                    # same gates as the hooks, all files
make changelog TITLE="feat(codemas): add day 4 potentiometer"
git commit -am "chore(changelog): update"                    # changelog commits are excluded from the changelog
git push -u origin HEAD
# Open a pull request (web UI or `gh pr create`), titled exactly as TITLE above.
```

After the PR checks pass, **squash merge**. The PR title becomes the one commit on `main`, and the branch is deleted.
If you edit the PR title later, run `make changelog TITLE="<new title>"` again and push.

## Commit and PR title format

```text
<type>(<scope>)[!]: <lowercase imperative subject>

[optional body: why]

[optional footers]
BREAKING CHANGE: <what people must do>
Refs: #123
```

### Types

| Type | Use for |
|---|---|
| `feat` | New capability: a calendar day, a project, a Makefile target |
| `fix` | Corrects wrong behaviour |
| `perf` | Faster or lighter without changing behaviour |
| `refactor` | Restructure with no behaviour change |
| `docs` | Documentation only |
| `test` | Tests and checks only |
| `build` | Tooling and build: pre-commit hooks, tool pins |
| `ci` | Pull-request checks on the git host |
| `chore` | Maintenance that fits nowhere else |
| `revert` | Reverting an earlier commit |

### Scopes (required)

| Scope | Area |
|---|---|
| `codemas` | `codemas/`: the 12 Projects of Codemas calendar |
| `glow` | `let-it-glow/`: the Let it Glow calendar |
| `projects` | `projects/`: Pi 4 + Pico projects |
| `pi` | Pi 4 setup notes and config |
| `archive` | `archive/`: the 2023 originals (normally untouched) |
| `scripts` | `scripts/`, `Makefile` |
| `docs` | Documentation: README, notes |
| `claude` | `CLAUDE.md` files, `.claude/` skills, agents, settings |
| `repo` | Repository-wide files: `.gitignore`, `.gitattributes`, pre-commit and ruff config |
| `ci` | Git host adapter files (`.github/`, `scripts/git-host-settings.sh`) |
| `deps` | Library and tool version bumps |
| `changelog` | Changelog regeneration (excluded from the changelog itself) |

Adding a type or scope means updating `.pre-commit-config.yaml`, `.github/workflows/pr-checks.yml` and this page together.

### Breaking changes

Add `!` after the scope (and optionally a `BREAKING CHANGE:` footer) when someone must act, for example rewiring a
breadboard or reflashing a Pico's firmware.

## Secrets (public repo)

- Never commit Wi-Fi details, API keys, home IP addresses, VLAN details or SSH keys.
- MicroPython settings that are private go in a `secrets.py` that is git-ignored; commit a `secrets.example.py` instead.
- Backstops: gitleaks and `detect-private-key` (pre-commit), and GitHub secret scanning.

## What `main` enforces

The settings are code (`.github/rulesets/main.json`, `scripts/git-host-settings.sh`), applied with
`make git-host-settings APPLY=1`.

| Rule | Effect |
|---|---|
| Pull request required, squash merge only | No direct pushes; one commit per PR |
| Required checks: **PR title**, **Changelog** | Conventional title, and `CHANGELOG.md` already includes it |
| Signed commits | Unsigned commits are rejected on `main` |
| Linear history, no force push, no deletion | History can't be rewritten |
| No bypass | Applies to admins too |

## Never

- `git commit --no-verify`, `--no-gpg-sign`, or force-pushing a shared branch
- Editing `CHANGELOG.md` by hand
- Committing secrets, Wi-Fi details or home network details
