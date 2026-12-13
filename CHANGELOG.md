# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).
No versions have been tagged yet.

## [Unreleased]

### Added

- `.gitignore`, `.gitattributes` (LF normalisation, vendored paths) and `.editorconfig`.
- `CODEOWNERS` and a pull request template.
- Explanatory comments in `config`, `config.legacy`, `i3blocks.conf`, `status.toml`,
  `swap.sh`, `touchpad.sh` and `swap-legacy.py`.
- CI workflow: `i3 -C` on both configs, shellcheck on maintained scripts and
  syntax checks on bundled ones.
- Dependabot for GitHub Actions.
- MIT `LICENSE` for repository-authored files (bundled third-party files keep
  their own licenses).
- `CONTRIBUTING.md` and a Contributing section in the README.
- `CLAUDE.md` with project commands and conventions for Claude Code.
- License badge in the README.

### Changed

- README rewritten: install and symlink steps, dependency list, keybinding and
  workspace tables, project structure and third-party credits.
- `config` and `config.legacy` use `~/` instead of `/home/cdrrazan/`, so they
  work for any user.
- Renamed `config-1` to `config.legacy` and `sw.py` to `swap-legacy.py`.
- `swap.sh` and `i3lock-fancy-multimonitor/lock` are now shellcheck-clean.

### Removed

- `i3_old_resources/` archive (still available in git history).

### Fixed

- README pointed to `~/.i3/config`; the config actually lives in `~/.config/i3/`.
- README listed `pactl` as an apt package; it ships in `pulseaudio-utils`.
