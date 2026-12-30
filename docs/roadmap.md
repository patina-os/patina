# Roadmap

patina ships in phases. Each phase ends with something a user can run, and nothing in a
later phase may break an earlier one. Path A (stock Debian plus `patina install`) is the
reference path and must work at every point. The numbers give the order the phases are
finished in, not the order they were prepared in: the image and the device entries were
written as data before the layer's own commands existed, so Phases 3 and 4 carried
ticked items while Phase 1 was still open.

Status: public preview (`v0.1.0-alpha.19`: Path A, and Path B on amd64, run on an HP
EliteBook and through Try patina for Windows; the arm64 image is out for its first
installs). The core commands exist and the smoke test runs `patina install` twice in Debian 13 containers on both
architectures; the live image builds and boots to the installer in CI; the Plasma
renderer and the themes, aurora by default, render from data and switch without
leftovers in the same containers. The run on a fresh Debian 13 VM with Plasma that
closes Phases 1 and 2 passed in October 2026, and what it found is fixed; those fixes
are checked in CI only, so the alpha's testers' runs confirm them. The image passed its
first manual install in an amd64 VM, first boot included, so the alphas from
`v0.1.0-alpha.3` hand out the amd64 image; Phase 3 waits for the same install on arm64.

Settled on this roadmap: the TUI helper is `gum` (Debian 13 ships 0.14 on both
architectures); the office suite is Euro-Office; the terminal is kitty until Debian
carries Ghostty; the developer tools are part of the default desktop bundle (all
Phase 1); the first theme is purple with generated artwork (Phase 2); the agent tools
integrate through a shortcut, a terminal profile and Ollama as the local backend
(Phases 1 and 2); the system tuning CachyOS ships as configuration is copied as data for
every install, its kernel and rebuilt packages are not (Phases 1 and 2); the first theme
is called amethyst and the agent shortcut opens opencode, the free one, by default
(Phase 2); the first fonts were Inter and JetBrains Mono, and the installer, the boot menu, the
login screen and the splash share the theme's look, rendered from its palette (Phase 3).
The redesign of October 2026 replaced the first look: datum (graphite, ice, coral, a
contour map) is the default theme and amethyst an option, the words are set in Source
Sans 3 and the wordmark in Sora, and the mark is text, a summit shaded with the letters
of patina (Phase 2; `docs/design/futures.html` keeps the eight directions). Later that
month aurora, made for OLED screens (true black, green accent, violet second colour, a
glowing contour map), became the default with a light mode beside its dark one, and the
marks moved to its violet and green; datum is an option, and amethyst was removed
after the first VM run (Phase 2).

## Phase 1: the core commands on x86_64 (Debian 13)

`patina install` without a TUI yet: it installs what the manifest says, through the apt
backend, Flathub and the upstream recipes, plus the commands around it. The "done when"
run on a real VM passed in October 2026.

- [x] `patina install`: the `base` and `desktop` bundles, the Flathub remote and the
  flatpaks, the upstream recipes (npm, uv, the Go `yq` release binary); bundles chosen
  by flags, no prompts; honours `PATINA_UNATTENDED=1` (defaults for everything).
  Flatpaks are installed per user, like the layer itself; nothing needs sudo except the
  backend's commands
- [x] the extended desktop bundle, from Debian 13's archive on both architectures:
  kitty as the terminal (Ghostty is in neither Debian's archive nor Flathub; it takes
  kitty's place in Phase 6 if Debian 14 carries it) and the developer tools fish,
  starship, bat, eza, fzf, ripgrep, lazygit, btop, zoxide, atuin, git-delta, neovim and
  fastfetch; the Zed editor from Flathub (`dev.zed.Zed`, free licences, listing not
  verified by its publisher) with its telemetry and AI off through `defaults/apps.yaml`. Not in
  Debian 13 and therefore not shipped: helix, yazi, zellij, difftastic, wezterm
- [x] the opt-in `agents` bundle: Claude Code, Codex CLI, opencode and Ollama from their
  upstream installers, Claude Desktop from Anthropic's signed apt repository. Ollama is
  the local backend: its installer sets up the service, `patina install` points
  opencode at `localhost:11434`, and the office suite too if Euro-Office kept
  ONLYOFFICE's AI plugin (to verify), so documents never leave the machine
- [x] the office suite: Euro-Office, the AGPL-3.0 fork of ONLYOFFICE by a European
  consortium (IONOS, Nextcloud, XWiki, OpenProject and others; first stable release
  June 2026), desktop editors for amd64 and arm64. Debian does not package it and
  Flathub does not carry it yet (an upstream issue is open), so it comes from
  Nextcloud's signed apt repository, where the signed builds are published as Nextcloud
  Office (package `nextcloud-office-nextcloudoffice`): an `apt-source` recipe in
  `manifest/upstream.yaml`, moved to Flathub as soon as Flathub carries it. This is the
  one default that comes from an upstream apt repository; the rule in `manifest/` says
  when that is allowed
- [x] the everyday apps in the desktop bundle: Firefox ESR (its policies under
  `defaults/system/firefox/`: no telemetry, studies, Pocket or sponsored content),
  Okular, Gwenview and Haruna from Debian's archive, each with its glyph in
  `desktops/plasma/icons.yaml`; Tauon (the music player, GPL-3.0) from Flathub
  (`com.github.taiko2k.tauonmb`) moved with Zed to the opt-in `extras` bundle after the
  first VM run, since their runtimes take over 2 GB; in November 2026 extras became
  `headstart` (Zed, kew, ncspot, Telegram, Vesktop, Signal, LocalSend, OBS Studio), with
  kew in Tauon's place
- [x] the opt-in `artcraft` bundle: the ArtCraft Launcher (MIT or Apache-2.0) as an AppImage
  from its release, a `binary` recipe pinned at 0.8.1, which installs and updates the
  ArtCraft apps the user picks; the renderer adds its menu entry. Neither Debian nor
  Flathub carries the suite, and most of its apps are still in development
- [x] the system tuning, in the `base` bundle for every install, after what CachyOS
  ships as configuration (its `cachyos-settings` package, GPL-3.0): zram with zstd
  through `systemd-zram-generator`, I/O scheduler udev rules (bfq for disks,
  mq-deadline for SATA SSDs, none for NVMe), the memory sysctls for zram, a journald
  size cap, shorter systemd stop timeouts, THP defrag, `irqbalance`, `systemd-oomd`, a
  `MODULES=dep` initramfs and a one-second GRUB timeout. The files live as data under
  `defaults/system/` and are written through the apt backend's one sudo path, the only
  place the layer touches `/etc`; `patina doctor` reports them. Not copied: the kernel,
  the rebuilt packages, the disabled NMI watchdog and relaxed pointer restrictions, the
  US NTP servers, the Nvidia options
- [x] `patina update` (git pull plus pending migrations), `patina migrate`,
  `patina doctor` (base and architecture, `yq`, missing packages, state directory)
- [x] verified package names: the "illustrative" notes in `manifest/` go away
- [x] CI: the smoke job runs `patina install` unattended, twice, in the Debian 13
  containers on x86_64 and aarch64 (the ARM plan's first step happens here)
- [x] the run that closes the phase: a fresh Debian 13 VM with Plasma, `git clone`,
  `patina install`, a second run, `patina doctor`; what it shows missing goes back into
  the data. The CI containers prove everything but the systemd side (zram, oomd, the
  schedulers, GRUB and the initramfs) and the sudo path as a user; the steps are in
  `docs/vm-run.md`. Passed in October 2026; what it found (the AI opt-in, the extras
  bundle, the themes' directory, a failing flatpak stopping the install) is fixed and
  checked in CI, and the testers' runs of 0.1.0-alpha.2 confirm it
- Done when: a fresh Debian 13 VM with Plasma gets the whole app stack with one command,
  a second run changes nothing, and `patina doctor` reports clean.

## Phase 2: theming (the Plasma renderer and the first theme)

The code and the data are in, and the same VM run showed the look on a real Plasma
desktop.

- [x] `desktops/plasma/apply.sh` and its templates, against Plasma 6.3 as Debian 13
  ships it: colour scheme, Konsole and kitty profiles, GTK and Qt consistency,
  wallpaper, keybindings from `defaults/keybindings.yaml`, settings from
  `defaults/settings.yaml`. A generated look-and-feel package hands a fresh session
  (the image's first login) the whole theme at once
- [x] the first theme under `themes/`, amethyst, and `defaults/settings.yaml` pointing
  at it: a purple signature palette that continues the logo's pink-to-purple gradient,
  and two wallpapers kept as SVG in the theme and rendered at apply time, abstract
  organic forms with Google DeepMind's visualisations on Pexels as the reference style,
  never their files; the artwork is CC-BY-SA-4.0 and the theme data GPL-3.0-or-later
- [x] the redesign: datum, chosen from eight directions (`docs/design/futures.html`),
  becomes the default theme with a contour map drawn once as SVG; the mark becomes text
  (`branding/logo.txt`, typeset in `wordmark.svg` and `icon.svg`, dots in
  `icon-small.svg`), the name in block letters (`wordmark.txt`); Source Sans 3
  and Sora join JetBrains Mono; the bar floats. amethyst stays as an option
- [x] aurora, the OLED theme: true black with lifted panels, a green accent and violet
  as the second colour (`accent` and `accent_alt` name them in any theme), a glowing
  contour map; a light mode beside the dark one (`patina theme mode`, a `light:` block
  in the theme); the marks in violet and green; datum stays as an option
- [x] the agent shortcut: the `agent` action in `defaults/keybindings.yaml`
  (Meta+Shift+A; Meta+A, the `ask` action, asks it in the command palette)
  opens the agent CLI of `defaults/settings.yaml` (opencode by default) in a dedicated
  kitty profile the renderer writes from the palette; the action is skipped when the
  `agents` bundle is not installed
- [x] `patina theme list|set|current`; `patina install` applies the default theme and
  honours `PATINA_THEME=<name>`
- [x] themes from git: `patina theme install <git-url>|update|remove`, data only, into
  `~/.config/patina/themes/`, after Omarchy's theme installs
- [x] a cheat sheet: `patina keys` and Meta+K, from `defaults/keybindings.yaml` and
  Plasma's essentials as data
- [x] curated keybindings and settings: the placeholders in `defaults/` became the real
  defaults, including the Plasma-side speed settings: KWin's lowest-latency policy, a
  halved animation factor, Baloo limited to file names under home, the Wayland session
  as the login screen's default (`defaults/system/sddm.conf.d/`), and no autostart
  entries beyond Plasma's own
- [x] the desktop's shape as data: a bar with the start button alone in its centre,
  so the start menu opens in the middle, and the task icons at its left end (the
  Windows 11 arrangement, the button leading the icons in the centre, as an option)
  through the look-and-feel package's layout script, so a
  fresh login and the first `patina install` start with it and `patina theme set
  --layout` brings it back; new windows centred at one share of the screen through KWin's placement and
  one window rule. No automatic tiling: Plasma has none and a KWin script from the
  store is code we would maintain; the tiling desktop is Phase 7
- [x] the terminal for every desktop: `desktops/terminal/` renders kitty, the fastfetch
  greeting, a btop theme and a neovim colour scheme from the palette, and points bat,
  git-delta and fzf at the terminal's colours, which kitty takes from the theme; the
  Hyprland add-on (Phase 7) reuses it unchanged
- [x] CI: the smoke test checks the rendered files and settings, that setting the theme
  again changes nothing, and that a copy of the theme under another name renders and
  switches back without leftovers
- [x] the run that closes the phase: the theme on a real Plasma desktop, the live
  reload inside a session and the wallpaper through the look-and-feel package at a
  first login; what looks wrong goes back into the data (the same VM run,
  `docs/vm-run.md`). Passed in October 2026; what it found (the floating bar, every
  window see-through, the start menu's glass, icons and favourites, KDE's splash after
  login) is fixed and seen in the desktop workflow's screenshots, and the testers' runs
  of 0.1.0-alpha.2 confirm it on a real desktop
- Done when: one theme renders the whole desktop from data, `patina theme set` switches
  and switches back without leftovers, and a theme pack made by copying
  `themes/_template` renders without a code change.

## Phase 3: the branded install (TUI, first boot, the live image)

- [x] the `patina install` TUI with `gum`: on a terminal it asks the theme and the app
  bundles (the agent tools among them), shows a summary and waits for a yes; Nextcloud
  is part of the desktop bundle. The unattended mode from Phase 1 stays the contract
  the image's first boot uses
- [x] one look from the boot menu to the desktop, every colour from the default theme's
  palette: the live image's GRUB menu (theme and splash), the installer (a stylesheet
  down to the partition page, the wordmark, a veiled wallpaper, three still slides; after
  the first VM run the start menu's glass and grain, accent icons, a spaced sidebar and
  Source Sans 3 as the live system's standard font), the
  login screen (the theme's wallpaper through the backend's sudo path, Source Sans 3), the
  Plasma splash (the wordmark and one accent line), the install TUI and the fastfetch
  greeting. Source Sans 3, Sora and JetBrains Mono are the layer's fonts; the typeset wordmark
  patina is the mark of screens, the ASCII mark the mark of terminals
- [x] live-build configuration: a small live system that carries only Calamares, the
  network stack and firmware; Plasma and the base bundle are fetched from Debian's
  mirrors during the install
- [x] Calamares configuration and branding as data: disk, user, locale and keyboard
  pages; the AI agent, the apps, more apps and the theme are pages too (October 2026),
  so first boot asks only for the user's password (sudo, as on Path A); a cloud
  agent's provider and key are the welcome's, at the first login (November 2026)
- [x] first-boot unit and script that run the same `patina install` as Path A
- [x] the `iso` workflow: native builds on GitHub's x86_64 and aarch64 runners, boot
  test in QEMU, upload to the GitHub release of a tag only when both boot tests passed
- [x] both images build and pass the boot test in CI (amd64 under KVM, arm64 under
  emulation), on every pull request that touches the image
- [x] the boot test takes a screenshot of the installer screen; the README shows it
  from `docs/screenshots/`
- [x] the `desktop` workflow takes a screenshot of the finished desktop: Path A in a
  Debian 13 container, then a Plasma X11 session on a virtual framebuffer
  (`desktops/plasma/screenshot.sh`) with the theme applied inside it and kitty with
  the greeting; the README shows it from `docs/screenshots/`
- [x] the same session takes the command palette, centred on the empty desktop, with
  kortex's answer to `ai install photocraft` and its Allow once, Always and Deny, from
  kortex's scripted demo model, and the start menu in the light mode; the README
  shows both
- [x] branding within Debian's trademark policy (`docs/branding.md`, the logo)
- [x] the AI agent as a question of the install: local (opencode with Ollama and the
  model that fits the memory), cloud (opencode with a provider picked from
  `ai.cloud.providers`, European ones first) or none, as the `ai-local` and `ai-cloud`
  bundles; asked by the TUI after the bundles and by the installer's own page
  (Calamares' `packagechooser`), whose answer reaches the first boot as `PATINA_AI`.
  Permissions ask before changes; `defaults/agent.md` is its standing instruction
- [x] the agent in the command palette: [kortex](https://github.com/patina-os/kortex), a
  KRunner runner in a repository of its own (its own language and releases, useful on
  any Plasma desktop), that hands what is typed after `ai` to the agent's `opencode
  serve` and shows the answer and the confirmations in KRunner. Both AI bundles install
  its tagged release (the `git` method of `manifest/upstream.yaml`)
- [x] one manual install in a VM per release, until Calamares can be driven unattended
  (upstream has no unattended mode; see `iso/README.md`): boot, answer the installer,
  first boot ends in `patina firstboot: done`, and the desktop looks like the
  screenshot in `docs/screenshots/`. Passed on amd64 in October 2026; it is repeated
  for every release that attaches the images
- Done when: boot, answer the installer, finished desktop identical to Path A, in a VM
  on both architectures.

## Phase 4: ARM hardware

Per-device data under `devices/`, only once a device boots Debian's kernel. Each one has
a row in `docs/hardware.md`. Apple Silicon Macs run patina in a virtual machine (UTM's
QEMU mode, `devices/qemu-arm-vm/`), like any aarch64 VM; natively they wait for Debian's
kernel, as the other waiting rows do.

- [x] `devices/raspberry-pi-4/`: data only, status untested, with the manual validation
  procedure (Debian's official Raspberry Pi image, USB SSD, clean reimage per run)
- [ ] Path A on a Raspberry Pi 4; the goal is correctness, not UX. Needs Phase 1 and
  the hardware
- [x] the Pi 4 family detected (`brcm,bcm2711`), its kernel's command line from
  `/etc/default/raspi-extra-cmdline` (no GRUB on a Pi), the procedure on Debian's
  official image; `devices/raspberry-pi-5/` from Debian's 13-backports Pi image
  (December 2026, after the ARM test round)
- [x] `devices/snapdragon-8cx-gen3/`: the ThinkPad X13s, which Debian 13's own kernel
  and firmware run, with an entry in the arm64 image's boot menu (December 2026)
- [ ] one run on a ThinkPad X13s. Needs the hardware
- [x] `devices/qemu-arm-vm/`: QEMU's Arm machine (UTM's QEMU mode), its guest tools
  (December 2026)
- [x] `devices/snapdragon-x-elite/`: status untested. Debian 13 runs on these laptops
  from the kernel in `trixie-backports` (the Debian wiki documents the ThinkPad T14s
  Gen 6, installed by hand); the boot loader has to pass the model's device tree.
  The firmware of trixie-backports covers two Lenovo models and the Dell XPS 13 9345;
  the rest need firmware from their Windows partition
- [x] the arm64 image boots them (November 2026, a decision of the maintainer's, in
  place of "the image cannot"): its kernel is the one of `trixie-backports`, its boot
  menu has an entry per model with Debian's firmware, which loads the device tree, and
  the installer writes the device's boot files to the disk. Written from Debian's
  documentation and sources; no laptop has started it yet
- [ ] one run on a Snapdragon X Elite laptop (`docs/x-elite-run.md`, on a ThinkPad T14s
  Gen 6): the image and its installer, or by hand where the stick does not get there.
  Needs the hardware. The firmware helper for the models Debian's archive does not
  cover is not written: Debian's `qcom-firmware-extract` (forky and sid) does that, and
  waits for a backport; Secure Boot and the small initramfs on these laptops follow
  that run
- [ ] Snapdragon X2 Elite: waiting for upstream. Device trees land in Linux 7.4, GPU and
  NPU drivers are still upstreaming, Debian 13's kernel is 6.12; Qualcomm announced
  Debian support for late 2026. No device directory until one boots Debian's kernel
- [ ] Nvidia RTX Spark laptops (N1X): waiting for upstream. On sale since October 2026,
  Windows only, no Linux commitment from Nvidia. Community bring-ups run on patched 7.x
  kernels with Nvidia's open driver; the platform patches are not upstream, Debian 13's
  kernel is 6.12. No device directory until one boots Debian's kernel
- Ideas from the ARM test round of December 2026, not decided: Try patina on Windows
  on Arm (winget's QEMU has an arm64 build with WHPX) and a UTM bundle for Macs; both
  would start from an arm64 disk image, which `iso/disk/` does not build (amd64 only)
- Done when: Path A passes on the Pi 4 and on one Snapdragon X Elite laptop with
  Debian's own kernel.

## Phase 5: the 0.1 release

- [x] the first alpha, `v0.1.0-alpha.1`: Path A only, the image stays in CI (the `iso`
  workflow attaches no images to an alpha tag); testers do the VM run of
  `docs/vm-run.md` and report it with the test report form
  (`.github/ISSUE_TEMPLATE/test-report.yml`). More alphas follow as their reports are
  fixed; the 0.1.0 below waits for the items under it
- [x] the installer for testers, `v0.1.0-alpha.3`: the `iso` workflow attaches the amd64
  image to an alpha's release, the one that passed its manual install; testers install
  from it with step 2b of `docs/vm-run.md`. The arm64 image follows its own install
  check
- [x] the arm64 image for testers, `v0.1.0-alpha.15`: attached before its install
  check, which is the run of `docs/x-elite-run.md` on a Snapdragon X Elite laptop; the
  release's notes say that nobody has installed from it yet
- [ ] `CHANGELOG.md`: the Unreleased section becomes 0.1.0
- [ ] tag `v0.1.0`; the `iso` workflow attaches both images to the release after the
  boot tests
- [ ] the manual install check from Phase 3 on the released images
- [ ] `patina update` from 0.1.0 to the next tag works, including at least one
  migration under `migrations/`
- [ ] `docs/hardware.md`: at least one x86_64 row at `works-with-caveats` or better.
  0.1.0 is for PCs first (December 2026, a decision of the maintainer's, in place of a
  row per architecture, which waits for hardware): the arm64 image goes out with it as a
  preview, which the README and the release's notes are to say. Its runs stay in Phase 4
- [x] `patina privacy`: what leaves the machine, who runs that server, where, why, and
  how to turn it off, from one list (`defaults/connections.yaml`); lint checks that
  every Flathub app, upstream tool and service of patina's is in it
- [ ] README: the status lines and the install table say what works, and the
  screenshots are from the released images
- Done when: a user who reads only the README gets from the release page to a finished
  desktop on either path.

## Phase 6: Debian 14

When Debian 14 becomes stable (expected in 2027). The same layer; what changes is data.
Path A keeps working on Debian 13 for as long as Debian supports it; the image moves to
Debian 14.

- [ ] the distribution name in `iso/live/auto/config`, the `debian:13` container tags
  in the `smoke` and `iso` workflows, the firmware list of the live image
- [ ] the Plasma version the renderer targets
- [ ] a migration only if Plasma's configuration moved
- [ ] Ghostty takes kitty's place as the terminal if Debian 14 carries it (Ubuntu 26.04
  packages it, Debian's archive does not today); kitty stays otherwise
- Done when: both paths pass on Debian 14 and the release images are built from it.

## Phase 7: the Hyprland add-on

Needs Phase 6: Debian 14 carries Hyprland in its main archive, Debian 13 only in
`trixie-backports`, and the manifest installs from the main archive only. Never the
default. The contract is in `desktops/hyprland/README.md`.

- [ ] `desktops/hyprland/apply.sh` and its templates, from the same theme data as the
  Plasma renderer: window colours, Waybar, Fuzzel, mako and hyprlock styles,
  wallpaper, the keybindings of `defaults/keybindings.yaml` rendered to `bind` lines
  with the same chords as on Plasma, plus the tiling actions; the terminal comes from
  `desktops/terminal/` unchanged
- [ ] the agent workspace: `Meta+Shift+A` toggles a special workspace with the agent CLI in its
  kitty profile; `nvtop` for the local model's GPU load
- [ ] `patina menu`: networks (`nmtui`), Bluetooth (`bluetoothctl`), audio
  (`pulsemixer`), a package search over apt and Flathub (`fzf`), theme and update, as
  a list of commands in data, shown with fuzzel or `gum`; everything from Debian's
  archive
- [ ] a `hyprland` bundle; `patina install` offers the desktop; the smoke test resolves
  its packages
- Done when: the first theme renders on Plasma and on Hyprland from the same data,
  switching desktops keeps the theme, and `desktops/plasma/` is untouched.

## Later, unscheduled

- privacy after 0.1, in this order (December 2026): kortex says with each request whether
  it stays on the computer or which provider it goes to; the welcome shows `patina
  privacy`; a project folder marked local only, if opencode can enforce it (to test); a
  CI run that records what an idle desktop connects to and fails on a server the list
  lacks; a mirror of the repositories in the EU beside GitHub; the overview as a report
  for a workplace's data protection officer
- zypper (openSUSE), dnf (Fedora) and pacman (Arch) backends: kept as untested data under
  `manifest/backends/`, with the name maps for today's bundles. A smoke container and a
  README row with a status come only after Phase 5, one base at a time
- more themes and more devices, as contributors bring them and as devices boot Debian's
  kernel; neither needs a phase
- kortex from the KDE Store or Debian's archive instead of its tagged release, once one
  of them carries it
- the ArtCraft apps from Flathub instead of the launcher's AppImage, once Flathub
  carries them
- cliamp (MIT), the terminal music player, in an opt-in bundle once Debian's archive or
  Flathub carries it; today it comes only as an install script or a release binary

## Non-goals

Own kernel, own package repository, rebuilt packages, own binaries, proprietary or
US-cloud defaults, snap, Hyprland-first UX, Apple Silicon on a kernel other than
Debian's, supporting bases other than Debian before Path A and Path B are stable, a
separate "ARM edition".
