# Contributing

This is my personal i3 setup, but fixes and improvements are welcome. Keep changes
small and focused, and explain the *why* in the pull request.

## Setup

Fork the repo, then clone your fork somewhere other than your live config so you can
test without breaking your session:

```bash
git clone https://github.com/<you>/i3.git ~/dotfiles/i3
```

To try a change, point i3 at it (`ln -s ~/dotfiles/i3 ~/.config/i3`) and reload with
`$mod+Shift+r`.

## Branches and commits

- Branch from `master` and open the pull request back into `master`.
- Branch names follow `type/short-description`, e.g. `fix/swap-three-monitors`.
- Commits follow [Conventional Commits](https://www.conventionalcommits.org/):
  `feat:` `fix:` `refactor:` `docs:` `style:` `chore:` `build:` `ci:`.
  One concern per commit.

## Before you open a pull request

CI runs these checks; run them locally first (needs `i3-wm` and `shellcheck`):

```bash
i3 -C -c config && i3 -C -c config.legacy
shellcheck swap.sh touchpad.sh i3lock-fancy-multimonitor/lock
```

Also:

- Update the README (keybindings, workspaces, dependencies) if behaviour changed.
- Add an entry under **Unreleased** in `CHANGELOG.md`.
- Leave the bundled third-party files (`i3.py`, `i3blocks/*`,
  `i3lock-fancy-multimonitor/`) as close to upstream as possible.

## Style

- Formatting follows `.editorconfig`: 4-space indents for config and scripts,
  2 spaces for YAML, LF line endings.
- Shell scripts we maintain must pass `shellcheck`.
- Comments explain *why* a line exists (a workaround, a hardware quirk), not what it does.

## License

By contributing, you agree that your contributions are licensed under the
[MIT License](LICENSE).
