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

### Changed

- README rewritten: install and symlink steps, dependency list, keybinding and
  workspace tables, project structure and third-party credits.

### Fixed

- README pointed to `~/.i3/config`; the config actually lives in `~/.config/i3/`.
- README listed `pactl` as an apt package; it ships in `pulseaudio-utils`.
