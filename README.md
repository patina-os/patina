<h1 align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="branding/export/wordmark-blocks.svg">
    <img src="branding/export/wordmark-blocks-dark.svg" alt="patina" width="360">
  </picture>
</h1>

<p align="center">
  <a href="https://github.com/patina-os/patina/actions/workflows/smoke.yml"><img src="https://github.com/patina-os/patina/actions/workflows/smoke.yml/badge.svg?branch=main" alt="smoke test"></a>
  <a href="https://github.com/patina-os/patina/actions/workflows/lint.yml"><img src="https://github.com/patina-os/patina/actions/workflows/lint.yml/badge.svg?branch=main" alt="lint"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/licence-GPL--3.0--or--later-3cff9d?labelColor=0b0a10" alt="licence: GPL-3.0-or-later"></a>
  <a href="https://www.debian.org/releases/trixie/"><img src="https://img.shields.io/badge/based%20on-Debian%2013%20trixie-b77dff?labelColor=0b0a10" alt="based on Debian 13 trixie"></a>
</p>

<p align="center">
  <b>A free, European desktop OS.</b><br>
  Debian stable and KDE Plasma, polished: an AI agent in the command palette,<br>
  a guided first day, one design from boot menu to desktop.
</p>

## Download

| Get | Version | For |
|---|---|---|
| [**patina-amd64.hybrid.iso**](https://github.com/patina-os/patina/releases/latest/download/patina-amd64.hybrid.iso) | `v0.1.0-alpha.19` | PCs and VMs, x86_64 (~970 MB) |
| [**patina-arm64.hybrid.iso**](https://github.com/patina-os/patina/releases/latest/download/patina-arm64.hybrid.iso) | `v0.1.0-alpha.19` | ARM with UEFI: Snapdragon X Elite laptops, ThinkPad X13s, UTM and QEMU; first installs wanted. A Raspberry Pi takes Debian's Pi image, then Path A |
| [**TryPatina.exe**](https://github.com/patina-os/win-emulator/releases/latest/download/TryPatina.exe) | `v0.0.10` | Windows: runs patina in a window, no USB stick, no repartitioning |
| [SHA256SUMS](https://github.com/patina-os/patina/releases/latest/download/SHA256SUMS) | | check the ISO before you boot it |

Already on Debian 13 with Plasma? [Install with one command](#install).
All files: [patina releases](https://github.com/patina-os/patina/releases) ·
[Try patina releases](https://github.com/patina-os/win-emulator/releases).

> **Public preview, alpha.** Runs on real hardware (HP EliteBook 845 G7) and on Windows
> through Try patina. Not proven yet: an install from the arm64 image on an ARM laptop,
> and an update from one release to the next. The installer wipes the disk you pick.

<p align="center">
  <img src="docs/screenshots/desktop-amd64.webp" alt="The patina desktop with the aurora theme" width="49%">
  <img src="docs/screenshots/command-palette-amd64.webp" alt="kortex in the command palette: the agent asks before it installs the artcraft bundle" width="49%">
</p>

## Why patina

- **Ask, don't search forums.** Meta+A, then "the printer stopped printing". The agent
  finds the cause and proposes the fix. Nothing changes without your yes.
- **Ready for work on day one.** The welcome sets up Nextcloud, KeePassXC, mail, git with
  an SSH key and your phone, one step at a time, or all of it from your workplace's
  setup file.
- **One look, everywhere.** aurora, true black with neon green, from the boot menu over
  the installer and login screen to the desktop, the terminal and the editors.
- **Free and European by default.** Nextcloud, Euro-Office, Thunderbird, Element,
  KeePassXC, Firefox ESR with telemetry off. No US cloud and nothing proprietary as a
  default.
- **Stock Debian underneath.** No own kernel, no own packages, no own repository.
  Security updates come from Debian.
- **Fast.** CachyOS's system tuning (zram, I/O schedulers, sysctls), copied as
  configuration.

## The agent in the command palette

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/patina-os/landing/main/assets/kortex-ask-dark.svg">
    <img src="https://raw.githubusercontent.com/patina-os/landing/main/assets/kortex-ask-light.svg" alt="You ask kortex in plain words and the finished job comes back: printer fixed, PhotoCraft installed, Linear connected, a ticket filed, today's to-dos, a quiet fan" width="760">
  </picture>
</p>

Press **Meta+A** and say what you want. [kortex](https://github.com/patina-os/kortex)
hands it to a free agent and answers right in the palette, like a chat.

- **Fix:** "Why is my wifi so slow?"
- **Set up:** "Install PhotoCraft", "switch to the light theme"
- **Work:** scripts, servers, and your Linear, Notion, GitHub or Nextcloud

Every change asks first: what it does ("Deletes", "Runs as root"), the agent's words,
the command. **Meta+Shift+A** docks every step at the screen's edge.

Agents: [opencode](https://opencode.ai) (asks before every change) or
[Hermes Agent](https://github.com/NousResearch/hermes-agent) (asks before dangerous
ones). Model on your machine via Ollama, or a cloud provider you pick, European ones
first. Off until you turn it on. → [docs/ai-agent.md](docs/ai-agent.md)

## Install

**Path B, the image:** boot the ISO, answer the installer (disk, user, language, apps,
theme, agent), get the finished desktop. Plasma and Debian come fresh from Debian's
mirrors during the install.

**Path A, on stock Debian 13 with Plasma:**

```sh
sudo apt install git curl
git clone https://github.com/patina-os/patina.git ~/.local/share/patina
~/.local/share/patina/bin/patina install
```

It asks for theme and app bundles. Skip the questions with flags:

```sh
patina install --bundles minimal             # the look, kitty and Firefox ESR only
patina install --bundles desktop,artcraft    # the default apps plus ArtCraft
patina install --all                         # every opt-in bundle
patina install --list                        # what the bundles hold
```

From your next login, `patina` is on your PATH. Both paths end in the same system: the
image's first boot runs Path A.

| Command | Does |
|---|---|
| `patina update` | `git pull`, migrations, then a re-install of your bundles |
| `patina doctor` | checks the install, Nextcloud, KeePassXC and git |
| `patina privacy` | shows what leaves your machine, who runs that server, and how to turn it off |
| `patina theme set <name>` | switches the theme; `patina theme mode light` the mode |
| `patina ai` | the AI agent: on, off, login, services |
| `patina welcome` | the guided setup, again |
| `patina keys` | every shortcut at a glance (Meta+K) |

## Try it and report

Each report from a new machine finds something. Back up first, or use a VM with a
snapshot.

1. Follow [docs/vm-run.md](docs/vm-run.md) and tick each check (step 2b for the
   installer; verify the ISO against `SHA256SUMS`).
2. File a [test report](https://github.com/patina-os/patina/issues/new?template=test-report.yml)
   with `patina version` and the output of `patina doctor`.
3. `patina update` pulls fixes from `main`. A second run later is welcome.

Wanted most: the arm64 image on a Snapdragon X Elite laptop
([docs/x-elite-run.md](docs/x-elite-run.md)) or a ThinkPad X13s, a Raspberry Pi 4 or 5
([devices/raspberry-pi-4/](devices/raspberry-pi-4/README.md)), an Arm VM
([docs/vm-run.md](docs/vm-run.md)), and an update across releases.

## Learn more

| Page | Covers |
|---|---|
| [The AI agent](docs/ai-agent.md) | opencode vs. Hermes, local and cloud models, services, sudo, removing Ollama |
| [The welcome](docs/welcome.md) | the guided first day, your phone, a workplace's legend |
| [The look](docs/look.md) | aurora, light mode, datum, keybindings, the desktop's shape |
| [The apps](docs/apps.md) | the bundles and where every app comes from |
| [Privacy](docs/privacy.md) | what leaves your machine and how to turn it off |
| [FAQ](docs/faq.md) | why Debian, why Plasma, Omarchy, CachyOS, ARM, other bases |
| [Roadmap](docs/roadmap.md) · [Hardware](docs/hardware.md) · [Test rounds](docs/test-round.md) | what's next, what's tested, what was found |

## Supported bases

| Base | Architectures | Status |
|---|---|---|
| Debian 13 (trixie) | x86_64, aarch64 | reference base, preview |
| Debian 14 | x86_64, aarch64 | once it is stable |
| openSUSE Tumbleweed, Fedora, Arch Linux | | possible later; backend files kept, untested |
| Ubuntu, CachyOS | | not planned |

aarch64 is first-class: no separate ARM edition, only device data under `devices/`.
Apple Silicon Macs: in UTM's QEMU mode, from the arm64 image or Debian 13's arm64 netinst and then Path A ([docs/vm-run.md](docs/vm-run.md#on-an-arm-computer)).

## More screenshots

<p align="center">
  <img src="docs/screenshots/installer-amd64.webp" alt="The patina installer's welcome page" width="49%">
  <img src="docs/screenshots/start-menu-amd64.webp" alt="The patina start menu in the light mode" width="49%">
</p>

The installer and the start menu in light mode. Every screenshot is taken by CI, never
edited.

## How patina is made

Made by [Richard Kaufmann](https://github.com/richardkfm), its one maintainer, in
Germany, and co-authored by Claude, Anthropic's AI, through Claude Code: nearly every
commit says so in its `Co-Authored-By` line. Richard decides what goes in, reviews each
change before it is merged and runs patina on real machines. Every change passes CI on
x86_64 and aarch64. The [test rounds](docs/test-round.md) are run by AI testers, and
that record says so.

## Credits

patina owns the polish; nearly everything under it is other people's work. Thank you
to Debian and KDE, to every app and tool patina ships, to opencode, Hermes Agent, Ollama
and Anthropic, to the artists and type designers behind aurora, and to CachyOS and
[Omarchy](https://omarchy.org), which inspired it. The full list, with links:
[`docs/credits.yaml`](docs/credits.yaml), or `patina credits`. Someone missing? A pull
request adds them.

## Contributing

Test reports, theme packs and fixes are welcome: [CONTRIBUTING.md](CONTRIBUTING.md).
Vulnerabilities: [SECURITY.md](SECURITY.md). Questions and ideas:
[Discussions](https://github.com/patina-os/patina/discussions).

## License

GPL-3.0-or-later. Theme artwork may carry its own license, declared in each theme's
`theme.yaml`.
