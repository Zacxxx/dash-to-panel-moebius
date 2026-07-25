# Dash to Panel (Moebius)

This repository is a local development fork of
[Dash to Panel](https://github.com/home-sweet-gnome/dash-to-panel), based on
upstream tag `v73`.

## Identity

- Extension UUID: `dash-to-panel@moebius.local`
- Extension name: `Dash to Panel (Moebius)`
- Settings schema: `org.gnome.shell.extensions.dash-to-panel-moebius`
- Settings path: `/org/gnome/shell/extensions/dash-to-panel-moebius/`
- Translation domain: `dash-to-panel-moebius`

These identifiers intentionally differ from upstream so a development package
cannot overwrite the installed upstream extension or its settings.

## Safe development workflow

Build and validate without installing:

```bash
./scripts/build.sh
./scripts/verify.sh
```

Create an installable ZIP without installing or enabling it:

```bash
make zip-file
```

Do not enable this fork at the same time as upstream Dash to Panel. Both
extensions manage the GNOME main panel and publish the same compatibility
object for other extensions.

## Upstream updates

The official repository is configured as the `upstream` Git remote. Fetch new
work with:

```bash
git fetch upstream --tags
```

Keep fork-specific changes small and isolated so new upstream releases can be
merged or rebased with minimal conflict.

## License and attribution

This fork retains Dash to Panel's GNU GPL version 2 or later license and
upstream attribution. See `COPYING` and the credits in `README.md`.
