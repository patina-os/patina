# manifest/

Everything patina installs is listed here as data. Scripts read these files; they never
contain package names themselves. The one exception is the Go `yq` download in
`bin/patina-install`, because `yq` cannot read its own recipe; CI checks it equals the
recipe here.

```text
manifest/
  bundles/<bundle>.yaml    what to install, by canonical name, grouped for the installer TUI
  backends/<backend>.yaml  how one package manager installs it (apt is the reference)
  upstream.yaml            tools that come from their upstream installers (agent CLIs, yq,
                           the ArtCraft Launcher)
  steps.yaml               what a step of the welcome installs when it is picked
```

## Bundles

```yaml
name: dev
title: Developer tools   # its name wherever patina shows it: the install's list, the
                         # welcome's More apps and the installer's pages (assets.sh)
description: Shown in the TUI   # one line in the install's list of bundles, after the title
default: true        # preselected in `patina install`
required: false      # true only for base: the user cannot deselect it
packages:            # canonical names, resolved through backends/<backend>.yaml
  - git
flatpaks:            # Flathub application IDs; identical on every base, installed per user
  - org.kde.okular
upstream:            # keys of manifest/upstream.yaml
  - claude-code
ai: local            # only on the bundles that answer the AI question (local, cloud)
agent: hermes        # with `ai`: the agent it installs; opencode when left out
system:              # files of defaults/system/ written only with a bundle that names
  - sudoers.d/patina-agents  # them, removed once the machine has none (`patina ai off`)
```

A bundle with an `ai` key is not a line of the bundle list: it is the answer of the AI
question of `patina install` and the installer's agent and AI pages, the agent and
where its model runs (`ai-local`, `ai-cloud` for opencode; `hermes-local`,
`hermes-cloud` for Hermes Agent). The answer adds that bundle; `--bundles hermes-cloud`
and `PATINA_AI=cloud PATINA_AI_AGENT=hermes` do the same, and lint checks that the two
pages offer every agent and mode an AI bundle answers. Every other bundle that is not
required is on the installer's apps or more-apps page (`packagechooser-apps.conf` and
`-more.conf` under `iso/live/config/`); lint checks that none is left out.

Canonical names are the Debian package names, because Debian is the reference base.
A backend file maps them only where its own name differs. `patina install --list`
prints the bundles; `--bundles a,b` picks them (base is always in), `--all` takes every
one.

## Steps

`steps.yaml` names the packages a step of the welcome installs itself, the first time
it is picked, where its app is in no bundle: KDE Connect and qrencode for "Connect your
phone" (`phone.packages`). The names are canonical, as a bundle's; the step asks before
it installs, and nothing records them, since apt keeps them current from then on. A
step whose app the desktop bundle has names nothing here.

## Backends

A backend is one YAML file: the `ID` values from `/etc/os-release` it serves, the commands
for refresh, install and is-installed, the name map, and under `system` the commands
that write and remove a system file (`write`, for `defaults/system/` and a detected device's `system/`, `write_script` for a file of those that is executable, the keyrings and sources of
`apt-source` recipes, and the login screen's wallpaper and SDDM override the desktop
renderer writes; `write_private` for sudo's own files, at the mode 0440 visudo wants;
`remove` for a file no bundle of the machine names any more) with the commands run after a tuning file changed (`apply`). Every command that needs root starts with `sudo`; the scripts drop it when
they already run as root. Adding a base means adding a file here (and a container for
it in the smoke workflow), not editing scripts. `apt.yaml` is the reference and the only
backend CI runs; `zypper.yaml`, `dnf.yaml` and `pacman.yaml` are kept as data for
possible later bases and are untested: no container runs them until the roadmap
schedules that base. Their maps cover the packages the bundles name today; a new bundle
entry means checking the three maps too.

## Upstream recipes

`upstream.yaml` documents its methods at the top. Each recipe names what it leaves
behind, so `patina install` can skip it and `patina doctor` can report it: the `command`
on PATH (binary, script), the `package` (npm, uv, apt-source), or for a `git` recipe the
`ref` it was installed at, recorded in the state directory (a new `ref` installs again),
and its `data_files`: paths relative to the user's data directory (`$XDG_DATA_HOME`,
`~/.local/share` by default) that the repository's install script leaves at that ref.
A record without them counts as not installed, so a release removed by its own
uninstall script is reported and installed again.
Everything lands in the user's `~/.local` except an `apt-source` recipe, which goes
through the backend. The `git` method is for kortex, patina's own runner for KRunner: a
tagged release, installed per user by the repository's own script. A `script` recipe
may pass `args` to the installer, which bash runs: Hermes Agent's installer of its
release tag takes the tag's commit, so the code is the release's too.

## Sources, in order of preference

1. the base's own repositories (security updates are the base's job)
2. Flathub, for GUI apps we do not want to track
3. upstream installers, only for tools that have no packaged version worth using: an npm
   or uv package, the upstream's install script, a single release binary, or the
   upstream's own signed apt repository for an opt-in tool, and for a default only when
   the software is free and neither Debian's archive nor Flathub carries it (Euro-Office
   today; it moves to Flathub as soon as Flathub carries it); an opt-in app that is free
   and that neither carries may also come from its upstream's release (the ArtCraft
   Launcher's AppImage, a `binary` recipe), until one of them carries it

Never: snap, repositories we would have to maintain ourselves, binaries we build
ourselves, an upstream repository or installer for anything Debian or Flathub carries.
