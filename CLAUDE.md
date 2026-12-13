# CLAUDE.md

Project instructions for Claude Code. Follow everything here unless Rajan says otherwise in the session.

> Keep this file short and current. When a command or convention changes, update this file in the same commit. Personal, uncommitted overrides go in `CLAUDE.local.md` (gitignored).
>
> *Template source: `~/.claude/templates/CLAUDE.md`. Its rules mirror `~/.claude/rules/dev.md`; change both together.*

## Project

- **Name:** `i3`
- **What it is:** i3 window manager dotfiles (i3wm, i3blocks, i3lock, rofi) for Ubuntu with a multi-monitor setup
- **Repo:** `cdrrazan/i3` · **Visibility:** public
- **Stack:** i3 config · Bash/sh helper scripts · i3blocks · i3status-rust (`status.toml`, optional) · Python 2 legacy swap script
- **Live / demo:** none
- **Author:** Rajan Bhattarai (@cdrrazan) · github@rajan.dev

## Where planning lives

- **Tickets:** GitHub issues

Read freely. Creating, moving, completing or commenting needs Rajan's OK for that item.

## Commands

There is no test suite. CI (`.github/workflows/ci.yml`) runs these checks; run them locally before committing:

```bash
i3 -C -c config && i3 -C -c config.legacy                       # validate i3 configs (needs i3-wm)
shellcheck swap.sh touchpad.sh i3lock-fancy-multimonitor/lock   # lint maintained scripts
python3 -c "import tomllib; tomllib.load(open('status.toml', 'rb'))"   # parse status.toml
```

## Repo layout

- `config` — the live i3 config (loaded from `~/.config/i3/config`). `config.legacy` is the older variant.
- `swap.sh`, `touchpad.sh` — maintained helper scripts bound in `config`.
- `swap-legacy.py` — Python 2 swap script, bound only in `config.legacy`; needs `i3.py`.
- `i3blocks.conf` — status bar; `status.toml` is an unused i3status-rust alternative.
- **Vendored third-party code:** `i3.py`, `i3blocks/*`, `i3lock-fancy-multimonitor/`. Keep them close to upstream: syntax-check only, no lint, no restyling. They keep their own licenses (see README → Credits).

## How to work in this repo

1. **Before finishing any task:** checks above pass, and README (keybindings, workspaces, dependencies) and CHANGELOG `Unreleased` are updated if behaviour changed.
2. **Commit only when Rajan asks** ("commit", "commit this"; an approved `/rsynk-dev-ship` plan counts), then in small, atomic commits. If Rajan says "don't commit", "I'll commit" or "review only", leave changes unstaged and hand back suggested commit messages instead. One concern per commit, using Conventional Commits:
   `feat:` `fix:` `refactor:` `docs:` `style:` `chore:` `build:` `ci:` `perf:`
   Example: `fix(swap): skip outputs without a workspace`
3. **Branches:**
   - **Base branch:** `develop` if it exists on origin, else `master` (this repo's default). Flow: feature → base.
   - **Never commit directly to `develop` or `master`.** Always: create branch → commit → push → open a PR into the base. Only exception: Rajan explicitly says "commit to main" (or "straight to main"); then commit and push to the default branch that one time.
   - **Branch name:** `type/TICKET-desc`, or `type/desc` when there's no ticket. `type` is the Conventional Commit type.
   - **Push and PRs need Rajan's OK.** Never force-push, never merge a PR.
4. **Ask before:** changing keybindings Rajan relies on, adding dependencies, or replacing vendored code.
5. **Lead with one recommendation** and its reason; Rajan confirms decisions that shape scope or structure.
6. **Don't guess.** If context is missing, ask. Never invent URLs, version history or features in docs.

## Code standards

- Formatting follows `.editorconfig`: 4-space indents for config/scripts, 2 for YAML, LF endings.
- Maintained shell scripts must pass `shellcheck`. Quote variables; prefer `#!/usr/bin/env bash`.
- Use `~/` paths in configs, never `/home/<user>/`.
- **Inline comments explain *why*, not *what*:** hardware quirks, workarounds, non-obvious i3 behaviour. No commented-out code; git history keeps it.

## Required repo files

| File | Purpose |
|---|---|
| `README.md` | Badges (real ones only), features, requirements, install/symlink steps, keybindings, structure, credits, license, author |
| `LICENSE` | MIT for repo-authored files; vendored files keep their own |
| `CONTRIBUTING.md` | Setup, branching, commit style, checks |
| `CHANGELOG.md` | Keep a Changelog + SemVer. Add entries under `Unreleased` as you go. |
| `.github/PULL_REQUEST_TEMPLATE.md` | Summary, type, checklist |
| `.github/CODEOWNERS` | `* @cdrrazan` |
| `.github/workflows/ci.yml` | i3 config validation, shellcheck, syntax checks |
| `.github/dependabot.yml` | Weekly GitHub Actions updates, grouped minor/patch, limit 5 |
| `.editorconfig`, `.gitignore`, `.gitattributes` | Consistent formatting and line endings |

Skipped on purpose (dotfiles repo): code of conduct, security policy, issue templates, funding.

## Definition of done

- [ ] `i3 -C` passes on both configs
- [ ] `shellcheck` clean on maintained scripts
- [ ] README / CHANGELOG `Unreleased` updated if behaviour changed
- [ ] Atomic Conventional Commits, no secrets committed
- [ ] CI green

## Never

- Commit secrets or machine-private values
- Force-push, or commit directly to `develop` / `master` (unless Rajan explicitly says "commit to main")
- Mix unrelated changes in one commit
- Restyle or lint-fix vendored third-party files
- Write placeholder images, fake badges, or invented docs content
- Start, stop or restart i3, servers or background processes unless asked
