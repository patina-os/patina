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
  A free, European desktop OS: an AI assistant in the command palette, a guided first
  day, one design from the boot menu to the desktop, and free-software apps from
  Europe. Based on Debian stable and KDE Plasma; it builds no packages of its own.
</p>

**Status: public preview (`v0.1.0-alpha.18`).** patina installs the app stack, the AI
agent, the system tuning and the default theme, aurora, on Debian 13, from one command
or from its own installer, and it has run on real hardware: an HP EliteBook 845 G7
(Path A) and Windows through [Try patina](https://github.com/patina-os/win-emulator). Every
change is installed twice in Debian 13 containers on x86_64 and aarch64 and screenshotted
in a Plasma session in CI, and both installer images boot in QEMU; the installer passed
a manual install in a VM, and four test rounds and an agent test found more than 170
issues, fixed or recorded in [docs/test-round.md](docs/test-round.md). Not proven yet:
an install from the arm64 image on an ARM laptop, and an update from one release to
the next. The version numbers keep their `alpha` until 0.1.0.
[Try it and report](#try-it-and-report) says how; see the [roadmap](docs/roadmap.md).

## The agent in the command palette

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/patina-os/landing/main/assets/kortex-ask-dark.svg">
    <img src="https://raw.githubusercontent.com/patina-os/landing/main/assets/kortex-ask-light.svg" alt="You ask kortex in plain words and the finished job comes back: printer fixed, PhotoCraft installed, Linear connected, a ticket filed, today's to-dos, a quiet fan" width="760">
  </picture>
</p>

Meta+A and what you want, in your own words, or any search in the command palette or
the start menu: [kortex](https://github.com/patina-os/kortex), patina's KRunner runner,
hands the request to the AI agent you picked and talks with you right in the command
palette, as in a chat. Each change the agent wants to make asks first: what the step
would do ("Deletes", "Runs as root", "Changes your network"), the agent's own words and
the command, with Allow this once and Don't, stop here as rows under it. Meta+Shift+A docks the agent's own view at the screen's
right edge, every step and command, while you work on beside it. It is made for three
things:

- **Troubleshooting.** "Why is my wifi so slow?", "the printer stopped printing":
  the agent looks where a forum thread would send you (the journal, the network, the
  print queue), says what it found and proposes the fix, which waits for your yes.
- **Getting Linux to work for you.** "Install PhotoCraft", "switch to the light theme":
  say what you want, not the commands for it. The agent knows how this machine is put
  together and changes it the patina way (`defaults/agent.md`).
- **Working with an agent.** Scripts, projects, your servers, and the services you
  connect (Linear, Notion, GitHub, Nextcloud). Close the palette while it works and a
  notification brings the answer back, or says that the agent asks; Meta+A opens the
  conversation on it.

An agent can be wrong, a small local model more often: read what it proposes before
you allow it. [opencode](https://opencode.ai) asks before each change and looks
around without asking: expect one to a few questions per task.
[Hermes Agent](https://github.com/NousResearch/hermes-agent) remembers you, changes
files and installs apps without asking, and asks only before a command it counts as
dangerous. Both are free software, with a model on your
machine or from a cloud provider you pick, once you turn one on;
[The AI agent](#the-ai-agent) says more.

<sub>Examples drawn as a diagram, from patina's [landing page](https://patina-os.github.io/landing/);
nothing real runs in it. The command palette itself is among the
[screenshots](#screenshots), and kortex's [README](https://github.com/patina-os/kortex#readme)
shows a recorded run.</sub>

## Screenshots

All taken by CI, never edited (`iso/README.md` says how). The installer's welcome page,
as the live image's boot test captures it (amd64, QEMU, Calamares as Debian 13 ships it,
branded through data), in British English, its sidebar and buttons glass over the
blurred wallpaper, with the AI agent's page among the steps:

![The patina installer's welcome page](docs/screenshots/installer-amd64.png)

The finished desktop, as the `desktop` workflow captures it (amd64, a Plasma X11
session on a virtual framebuffer after `patina install`): aurora, the default theme,
with its wallpaper, the bar of one-colour icons with the start button alone in its
centre and the pinned apps at its left end, and kitty, the one see-through window,
split in two: the fastfetch greeting beside btop.

![The patina desktop with the aurora theme](docs/screenshots/desktop-amd64.png)

The command palette in the same session, in the middle of the empty desktop, dark
glass with a light hairline round it: `ai install photocraft`, kortex's answer through
a real `opencode serve`, and the agent asking first: what the step would do, in
kortex's words ("Installs or removes software"), the agent's own, and `patina install
--bundles artcraft` under them, selected with a faint green tint; below it the answers
as rows, Allow this once and Don't, stop here. The model is kortex's scripted demo
model, since CI has none to run.

![KRunner with kortex in the middle of the desktop: the agent asks before it installs the artcraft bundle for PhotoCraft](docs/screenshots/command-palette-amd64.png)

The start menu in aurora's light mode (`patina theme mode light`), over its own
DeepMind wallpaper, open in the middle of the screen's width above its button: glass
the wallpaper glows through, the category icons in the accent, the apps by their names
alone, and the small patina mark as the user's picture while it is Debian's.

![The patina start menu in the light mode](docs/screenshots/start-menu-amd64.png)

## What it is

A free, European desktop OS, built around four things:

- **An AI assistant in the command palette.** Meta+A and what you want in plain words:
  [kortex](#the-agent-in-the-command-palette) hands it to a free agent (opencode or
  Hermes Agent), which finds the cause, fixes it or sets it up, writes code and works on
  your servers. opencode asks before every change, Hermes before what it counts as
  dangerous. Its model runs on your machine or comes from a cloud provider you pick,
  European ones first; the agent is off until you turn it on.
- **A guided first day.** patina's welcome sets up the machine for work, one step at a
  time: your cloud (Nextcloud), your passwords (KeePassXC), mail, git and an SSH key,
  your phone, or all of it from your workplace's setup file.
- **One design from the boot menu to the desktop.** aurora, true black with neon green
  and a light mode, runs through the boot menu, the installer, the boot splash, the
  login screen, the desktop, the terminal and the editors.
- **European, free-software apps by default.** The Nextcloud client, Euro-Office,
  Thunderbird, Element, KeePassXC and Firefox ESR with its telemetry off. No US cloud
  service and nothing proprietary is a default; the proprietary agent tools (Claude
  Code, Codex CLI, Claude Desktop) are an opt-in bundle, installed the way their
  upstreams intend.

Under it is a stock Debian 13 with KDE Plasma, curated defaults and system tuning;
patina builds no packages of its own.

It is inspired by [Omarchy](https://omarchy.org): the polish, the themes, the quick
branded boot-to-finished-desktop install, and the `git pull` plus migrations update
model. It does not copy Omarchy's tiling-first UX, patched kernel or own package
repository.

## What it is not

- not a fork of Debian: patina is an OS based on Debian that builds no packages of its
  own; every package comes from Debian's archive, Flathub or an upstream installer
- not a kernel, not a package repository, not rebuilt packages: security is the base's job
- not Hyprland-first: Plasma first; Hyprland may become an add-on later
- not native on Apple Silicon yet: Macs run it in a virtual machine (Debian 13 for
  arm64 in UTM), natively once Debian's kernel supports them

## The stance

1. Free software only. No snap, no proprietary defaults, no US cloud services as defaults.
   Proprietary agent tools exist as an opt-in bundle, never preselected. The AI agent
   is free software; its default model runs on your machine, and a cloud provider is
   your choice, European ones first.
2. Own the UI, own nothing that gets CVEs.
3. Data over code: themes, keybindings and package lists are data files; scripts stay thin.
4. Every design choice must reduce the work for a one-person, part-time maintainer.

## Install

Two paths, one layer. If they ever diverge, Path A wins.

| Path | What you do | Status |
|---|---|---|
| A: on stock Debian | Install Debian 13 with Plasma, `git clone` this repository, run `patina install` (it asks the theme and the app bundles on a terminal; flags or `--unattended` skip the questions) | preview (`v0.1.0-alpha.18`): installs the app stack, the system tuning and the theme; checked in CI containers on both architectures, a VM run, test rounds and on an HP EliteBook 845 G7 |
| B: the patina image | Boot a small live image, answer the installer (disk, user, locale), get the finished desktop. Plasma and the base are downloaded from Debian's mirrors during the install; first boot runs Path A | preview on amd64 (`v0.1.0-alpha.18`): the image builds and boots to the installer in CI (x86_64 and aarch64), and a manual install through the installer in an x86_64 VM passed with `v0.1.0-alpha.3`, first boot included; the installer's apps and theme pages of `v0.1.0-alpha.4` wait for testers' runs; the aarch64 image is in the release since `v0.1.0-alpha.15`, with boot menu entries for Snapdragon X Elite laptops, and nobody has installed from it yet ([docs/x-elite-run.md](docs/x-elite-run.md) is that run) |

```sh
sudo apt install git curl
git clone https://github.com/patina-os/patina.git ~/.local/share/patina
~/.local/share/patina/bin/patina install            # the default bundles: base, desktop
~/.local/share/patina/bin/patina install --bundles minimal   # the look with kitty and Firefox ESR only
~/.local/share/patina/bin/patina install --bundles desktop,artcraft   # plus ArtCraft
~/.local/share/patina/bin/patina install --all      # every opt-in bundle, agent tools included
```

At every login patina's welcome opens: a kitty window split in two, btop beside it.
It shows the first keys and what the install left for later, and its header names the
patina version running. Its basic onboarding (`setup`) gets the machine ready for work,
one step at a time:

- **The AI agent**: the agent, its provider's login and the services it can work with,
  through `patina ai`.
- **Your cloud data**, Nextcloud today: the client's own wizard, with the address you
  give filled in (the one your browser shows works too). You log in in the browser and
  choose what to sync to `~/Nextcloud`. The client is installed first on a machine
  without the desktop bundle.
- **Your password manager**, KeePassXC today: the database (`.kdbx`) it finds in your
  Nextcloud, a file you pick, or a new one it makes in your Nextcloud folder. KeePassXC
  then starts at every login in the tray, locks itself when idle and fills your logins
  in Firefox ESR through its KeePassXC-Browser add-on, which Firefox installs; Firefox
  no longer offers to save logins of its own.
- **Your mail** in Thunderbird, whose own wizard asks for your address; with Nextcloud
  connected, its calendar and contacts are added too.
- **Your phone**, through KDE Connect, over your Wi-Fi, with no account and no cloud:
  the step installs it from Debian, shows the phone app's page as a QR code, lists the
  devices it finds and asks the one you pick to pair, with the key both screens show.
  Then the phone's notifications show on the desktop, what you copy here is on the
  phone's clipboard and files go both ways. The Android app does all of it; on an
  iPhone the app works only while it is open and shows no notifications here.
- **git**: your name and e-mail for commits, `main` as the first branch, and an SSH key
  with a passphrase you type, whose public half it shows for your Git host.

![A drawn mock of the phone step: the welcome shows a QR code, finds the phone, both screens show the same key, then a phone's message shows on the desktop and kortex sends a file to the phone](docs/design/phone-step.gif)

The phone step and what follows it, as a drawn mock, not a screenshot (the film:
[`phone-step.mp4`](docs/design/phone-step.mp4); its page:
[`phone-step.html`](docs/design/phone-step.html)).

`patina doctor` says when your Nextcloud does not answer, its client is not running,
KeePassXC's database is gone or git has no name yet. Beside the onboarding, "More apps"
adds the bundles you did not pick, the agent tools among them as AI dev tools, through
`patina install`, and "Theme, update and check" switches the theme or its dark and
light mode, runs `patina update` and `patina doctor`.

Every list narrows as you type; ↑↓ and Enter pick, and Ctrl+C or the "← Back" at its
end goes one question back, in the welcome as in `patina ai` and `patina install`.
"Don't open at login" keeps the welcome in the start menu only ("Welcome to patina",
or `patina welcome` in a terminal), and "Open at every login again" brings it back;
KDE's own Welcome Center stays off.

A workplace can hand a new colleague its legend, one file with what the steps above
ask: the onboarding's first line, "Use your workplace's setup file", or
`patina legend acme.yaml`, checks it, shows what it holds and, after a yes, asks for each of
the bundles it names, imports its VPN files (WireGuard or OpenVPN, beside the legend,
each person's own) into NetworkManager, connects the agent's services and opens the
onboarding with the Nextcloud's address, the mail domain and the page for the SSH key
filled in. Every step still asks. A legend is values only, never a command, a password
or a key, and a file you were given, never an address patina fetches;
`defaults/legend/_template.yaml` is one to copy, `patina legend --check <file>` only
shows one, and `patina legend` says what of yours is still open.

`patina install --list` shows the bundles, `patina doctor` checks the result,
`patina theme list` and `patina theme set <name>` switch the theme (`PATINA_THEME=<name>`
picks one for the install), and `patina update` runs `git pull`, then any pending
migrations, then an unattended `patina install` of the bundles you have, so what they
gained since arrives too. `patina install` links the `patina` command into
`~/.local/bin`, which Debian puts on your PATH at login, so from your next login on
`patina` alone does.

## Try it and report

`v0.1.0-alpha.18` is the current release: on a fresh Debian 13 with Plasma (Path A),
from the installer, with the release's `patina-amd64.hybrid.iso` on a PC or in a VM
(Path B), or on Windows with [TryPatina.exe](https://github.com/patina-os/win-emulator),
which starts the release's ready-made disk. It is a preview: it runs on the machines
named above, and each report from another one finds something they did not. The
installer replaces the disk you pick, so back up first, or use a VM with a snapshot.

1. Follow [docs/vm-run.md](docs/vm-run.md): the VM, Debian 13, then `patina install`
   twice, the reboot, the apps and the look, ticking each check. The agents bundle
   (step 8) is optional. For the installer, step 2b replaces steps 2 to 4: check the
   image against the release's `SHA256SUMS`, boot it in the VM and answer the
   installer.
2. Open a [test report](https://github.com/patina-os/patina/issues/new?template=test-report.yml)
   with what passed and what did not, `patina version` and the output of
   `patina doctor`, failing or not. One report per run.
3. `patina update` brings fixes as they land on `main`; a second run on a later version
   is welcome.

Not covered yet: the installer on aarch64 hardware,
aarch64 hardware beyond CI (a Raspberry Pi 4 or a Snapdragon X Elite laptop is welcome, see
[docs/hardware.md](docs/hardware.md); the arm64 image has a boot menu entry for the
ThinkPad T14s Gen 6, and [docs/x-elite-run.md](docs/x-elite-run.md) is its run), and an
update from one release to the next.

## Supported bases

| Base | Architectures | Status |
|---|---|---|
| Debian 13 (trixie) | x86_64, aarch64 | reference base, preview |
| Debian 14 | x86_64, aarch64 | follows when it becomes stable |
| openSUSE Tumbleweed | | possible later; backend file kept, untested |
| Fedora | | possible later, not a priority; backend file kept, untested |
| Arch Linux | | possible later, not a priority; backend file kept, untested |
| Ubuntu, CachyOS | | not planned |

The layer itself has no architecture. aarch64 is a first-class target from day one; see
[docs/hardware.md](docs/hardware.md) for what has been tested.

## The look

One theme from the boot menu to the desktop, from one data file: the live image's boot
menu, the installer, the boot splash (the mark building itself while the machine boots),
the login screen, the Plasma splash, Plasma itself, Konsole, kitty,
GTK and Flatpak apps, the install questions, the terminal greeting and the tools in the
terminal (btop, neovim, bat, fzf, lazygit, eza, starship) all take their colours from
the theme's palette; the words are set in Source Sans 3, the details in
JetBrains Mono, the wordmark in Sora. The default theme is aurora, made for OLED
screens: true black, neon green as the accent and violet as the second colour, a
Google DeepMind visualisation from Pexels as the wallpaper (a white one of the same
series in the light mode) and a contour map that glows green to violet as the second.
Every app's icon is a monochrome glyph in the text colour, the folders are green, the
start menu (the patina mark, AI and self-hosting first) is glass the wallpaper glows
through, its category icons green, and it and the other popups carry a slight grain. It is
dark by default; `patina theme mode light` switches it to its light palette and
`patina theme mode dark` back. The mark is text, a summit shaded with the letters of
patina in violet with a green survey point, so the terminal and the screens show the
same one. datum (graphite, ice and coral around a contour map) stays as an option
(`patina theme set datum`).
Meta plus
one key opens the terminal (Return), the search (Space), the browser (B), the files (E)
and the AI agent: Meta+A asks it in the command palette, Meta+Shift+A shows what it does
in a panel at the right edge;
Meta+K shows all of them, and Plasma's own, at a glance (`patina keys`). Themes shared
in a repository of their own install with `patina theme install <git-url>`, as data
only. The
Plasma-side speed settings CachyOS is known for (lowest compositor latency, shorter
animations, file-name-only indexing, the Wayland session) are curated defaults. So is the
shape of the desktop: one bar with the start button alone in its centre, so the start
menu opens in the middle, the task icons at its left end, and new windows that open
centred at the same size. The first `patina
install` and every fresh login get the bar; after that your panels are yours, and
`patina theme set <name> --layout` brings the bar back.

## The app stack

Nextcloud client, Thunderbird, Element, KeePassXC, Euro-Office (the European, AGPL fork of
ONLYOFFICE), Firefox ESR (telemetry, Pocket and sponsored content off),
Haruna for video, Gwenview for images, Okular for PDFs, kitty as the terminal and a
developer kit (fish, starship, bat, eza, fzf, ripgrep, lazygit, btop, zoxide, atuin,
git-delta, neovim, fastfetch): the `desktop` bundle. bash stays the shell, with
starship's prompt and zoxide on; fish is there to switch to (`chsh -s /usr/bin/fish`)
and has the same, plus atuin's history search on Ctrl+R, which needs a hook bash lacks
in Debian. Gaming is not a focus.

Smaller or larger: `minimal` is only kitty and Firefox ESR, for a machine that gets its
apps elsewhere (the look and the system tuning come with every install), and
`headstart` is a power user's first day: the Zed editor, kew for music and ncspot for
Spotify in the terminal, Telegram, Vesktop (Discord) and Signal, LocalSend for files
to phones and OBS Studio. It is opt-in because those services are not European and
not the defaults: Element stays the messenger.

Opt-in, as an external package: the `artcraft` bundle (`patina install --bundles
artcraft`) brings the launcher of the [ArtCraft](https://craftingapps.org) suite, free
counterparts of Photoshop, Illustrator, Word, Excel, PowerPoint, Acrobat and seven
more, still alpha. Neither Debian nor Flathub carries it yet, so the ArtCraft Launcher
comes as its upstream's AppImage, pinned in `manifest/upstream.yaml`; you pick the apps
in it, and it installs and updates them and itself, outside apt. It sits among the
start menu's favourites, and moves to Debian's archive or Flathub as soon as one of
them carries it. Euro-Office stays the office suite of the default stack. Everything comes from Debian's archive except what it does
not carry: GUI apps we do not want to track come from Flathub, agent tools from their
upstream installers (npm, uv, Anthropic's own apt repository for Claude Desktop),
Euro-Office from Nextcloud's signed apt repository until Flathub carries it, and the
ArtCraft Launcher from its release. Ollama is the local backend the agent tools point at.

## The AI agent

`patina install` (and the installer's agent and AI pages) asks which AI agent, if any,
and where its model runs: on this computer or at a cloud provider. The agent is opt-in:
no agent is the answer preselected, and `patina ai on` turns one on at any time later,
as does patina's welcome, which offers it again at each login.
Both are free software:

- **[opencode](https://opencode.ai)** (MIT), the default agent: it asks before every
  change, on the machine and in a connected service, and runs commands that only look
  (`ls`, `ps`, `journalctl`) without asking. Asking more is the safer choice, and the
  one to take when you cannot judge afterwards what an agent did.
- **[Hermes Agent](https://github.com/NousResearch/hermes-agent)** (MIT, Nous
  Research): it remembers across conversations, and asks first only before a command
  it counts as dangerous (deleting a folder, formatting a disk, piping a download into
  a shell, root through `sudo -A`). It edits files, deletes a single file, stops a
  process or installs an app from Flathub without asking, and in the quarter of an hour
  after you entered your password (below) a plain `sudo`, which it does not count as
  dangerous, runs as root without asking too. patina sets its approvals to
  manual, so no second model decides which commands go through. It comes from its own
  installer, pinned to a release, and takes about 2 GB with its own Python and
  Node.js; it updates itself (`hermes update`). Its messaging, memory and scheduler
  stay as Hermes ships them until you set them up (`hermes setup`); patina sets up
  none of them.

And where the model runs:

- **none** (the default): no agent. `patina ai on local`, `patina ai on cloud` or
  `patina ai on hermes cloud` installs one later, `patina ai off` turns it off again,
  `patina ai login` picks a cloud agent's provider and logs in, `patina ai` says which
  one this machine has.
- **local**: Ollama runs the model on your machine. Setup offers the
  models of `ai.local.models` in `defaults/settings.yaml` that fit your memory and
  recommends one: NVIDIA's Nemotron 3.5 Bolt E4B, made for agents, from 16 GB, and
  Mistral's Ministral 3 3B below that. Ministral 3 8B and 14B and Qwen 3.5 4B and 9B
  are the others. All but Ministral 3 14B (from 20 GB) are small models: they get
  commands and facts wrong more often than a large one, so read what the agent
  proposes before you allow it; setup, the install and `patina ai` say so. Your
  requests and the answers stay on the computer; around them,
  opencode fetches its list of models from `models.opencode.ai` when it starts and the
  provider's package from npm on its first request, and KRunner keeps its last queries
  (kortex's README has the details). Ollama with its GPU libraries and the model take
  several GB of disk and a while to download.
- **cloud**: a provider you pick after the install: the welcome's first step at the
  next login, or `patina ai login`; the install and the image's first boot ask for
  neither the provider nor a key. Mistral and the other European providers come
  first, then your own OpenAI-compatible API (a company's, LiteLLM, vLLM, LM Studio:
  its address and key, then a model from the list it gives), Big Pickle, and Anthropic
  and OpenAI. With opencode the key stays in opencode's own login, patina never sees
  it; your own API's key is in `~/.config/patina/ai/`, readable by you only. Hermes
  offers Mistral (through its OpenAI-compatible API), your own API, Anthropic and
  OpenAI, and keeps the key in its own `~/.hermes/.env`, readable by you only.
  Big Pickle, OpenCode Zen's free model (opencode only), needs no account or key, to
  try the agent at once. With a US provider (Big Pickle, Anthropic, OpenAI) what you
  ask leaves the EU and falls under US law; the list, the install and `patina ai` say
  so. While Big Pickle is free, what you ask it may be used to improve the model, so
  ask it nothing private.

`patina ai off` leaves what was installed in place. Ollama takes the most space; its
own installer has no uninstall, and these are its documented steps:

```sh
sudo systemctl disable --now ollama
sudo rm -rf /etc/systemd/system/ollama.service /usr/local/bin/ollama /usr/local/lib/ollama /usr/share/ollama
sudo userdel ollama
```

Meta+A asks it in the command palette, as in a chat, and Meta+Shift+A shows its steps
in a panel docked at the screen's right edge. opencode
reads freely, and asks before anything that changes a file,
runs a command or reaches a server (`defaults/apps.yaml`); Hermes asks before what it
counts as dangerous, as above. `defaults/agent.md` tells either how
this machine is put together and how to change it the patina way. Your own
instructions go beside it: `patina ai prompt` (or "Edit the agent's instructions" in
the command palette, or the welcome's AI menu) opens `~/.config/patina/agent.md`, and
the agent follows what you write there (the language it answers in, how short, what it
leaves alone) from the next request, while patina's own keep coming with updates. If
five questions for a task of five changes are too many for you, `patina ai handover on`
(or "Allow the rest of this task" in the welcome's AI menu) adds an answer to each
question, "Allow the rest of this task": the later changes of that one request run
without asking, the answer lists them, and deleting, running as root, installing
software, changing or enabling a service (systemctl, timers, cron) and a connected
service's changes still ask every time. It is off by default, because that yes covers steps you
have not seen. What needs root (a
package, a driver, a system service) it runs with `sudo -A`, since it has no terminal
for sudo to ask in: a notification asks for your password, and its "Enter password"
opens a dialog in the theme's colours, so nothing you type elsewhere lands in it, in
the command palette right away and in the terminal from the next login after the agent
was installed. One password covers every sudo of yours for sudo's quarter of an hour,
in a terminal too, where Debian asks again in each (`/etc/sudoers.d/patina-agents`,
written with an AI or agents bundle). Nothing stores the password. Press Meta+A and type your request, or type it
into any search of the command palette (Meta+Space) or the start menu, which ends with
"Ask kortex: …" (first when it reads as a question):
[kortex](https://github.com/patina-os/kortex), a KRunner runner in a repository of its
own (so it also serves other Plasma desktops), is where you talk to the agent, opencode
or Hermes, as in a chat. While the agent works, one line says for how long and what it
thinks or does ("running a command"), one its last sentence and one its steps so far in
a word each, so the palette holds still; then the answer comes. Each change the agent
asks about is a row: what the step would do, which kortex works out from the step
itself ("Deletes", "Runs as root", "Changes a file"), then the agent's own words, which
it writes first because `defaults/agent.md` tells it to, then the command, since words
can be wrong; a step it did not explain shows as its command. Its answers are the rows
under it: Allow this once, Don't, stop here, and Always allow for a command that only
looks. Close the palette and a notification says when the agent asks or has answered;
one that asks takes your answer there, Allow once or Deny, and Meta+A or its
Show opens the conversation again. `ai` alone lists the recent conversations and
`kortex ›` shows the current one. The commands are in the panel: Meta+Shift+A, or Show
every step in the palette, opens the agent's own interface on the
conversation in a terminal docked at the screen's right edge, full height and a fifth
of its width, above your windows, so you go on working beside it; close it when you
have seen enough. Every AI answer installs kortex, from its tagged release.

### Services

The agent works with your services through MCP servers. Four are presets, off until you
turn one on: Linear and Notion sign in through the browser, GitHub with a personal
access token, and Nextcloud (calendar and tasks, notes, files, contacts, through the
community [nextcloud-mcp-server](https://pypi.org/project/nextcloud-mcp-server/),
pinned, with those apps only) with an app password; its address and user come from
the Nextcloud client where the welcome set it up.

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/patina-os/landing/main/assets/kortex-things-dark.svg">
    <img src="https://raw.githubusercontent.com/patina-os/landing/main/assets/kortex-things-light.svg" alt="kortex works with one thing at a time: your printer, settings and apps on the PC, your Nextcloud, Linear and GitHub online" width="500">
  </picture>
</p>

```sh
patina ai connect               # the presets, and which are on
patina ai connect linear        # sign in through the browser, on a terminal
patina ai connect nextcloud     # asks for the address, user and app password
patina ai disconnect linear
```

Ask the agent to connect one and it tells you the command to run: the sign-in in the
browser and the token are yours to give, on a terminal, so the agent never sees a
token. With either agent, a service's tools that change something (a ticket filed, a
note deleted) ask first, as a command does, with what they are given; the ones that
only read run without asking (`reads` in `defaults/services.yaml`), and a server of
your own asks for every tool. opencode does this through its permissions; Hermes,
which by itself asks before no tool of a service, through a hook patina sets
(`patina ai gate`). Tokens are kept readable by you only, in
`~/.config/patina/services/` for opencode and in Hermes' own `~/.hermes/.env`, and the
agent's configuration names them, never the token itself. A service connected while
the agent works reaches opencode at once through kortex, and Hermes from its next
conversation. Any other MCP server goes under `mcp` in
`~/.config/opencode/opencode.json` ([opencode's docs](https://opencode.ai/docs/mcp-servers/))
or `mcp_servers` in `~/.hermes/config.yaml` (`hermes mcp add`), or ask the agent to add
it.

## FAQ

**Is this a new distribution?** No. It is a layer on Debian and a live image that only
automates installing that layer. There is no patina kernel, package repository or
rebuilt package, and there never will be.

**Is it Omarchy for KDE?** It borrows Omarchy's polish, quick branded install and update
model, not its tiling UX, kernel or package repository. Themes are stored as
desktop-agnostic data, so a Hyprland rendering could be added later without touching them.

**Why Debian?** The strictest free-software archive of the large bases, the broadest
arm64 support, a two-year stable cycle that keeps maintenance low, and the ecosystem:
third-party installers, vendor packages and manuals assume apt. Debian 13 ships Plasma 6.

**Wasn't this on openSUSE?** It started there, and switched before anything shipped.
openSUSE has the better Plasma polish and the Open Build Service; Debian has the
ecosystem users actually meet. The package manifest is base-agnostic, so the openSUSE
backend stays as data for a possible later flavour.

**Is it fast like CachyOS?** It copies what makes CachyOS feel fast and is configuration:
zram, I/O schedulers, memory and systemd settings, a lean boot, low-latency Plasma
defaults. It does not copy the custom kernel or the rebuilt packages, because patina
owns nothing that gets CVEs.

**Why Plasma?** The most complete free desktop, and it already handles the cross-app
consistency (GTK, Flatpak portals) a layer would otherwise have to build.

**Does it run on ARM?** It is meant to. Phase 1 runs the bootstrap in an aarch64 container
in CI; real hardware starts with the Raspberry Pi 4 and continues with ARM laptops as they
gain Debian kernel support. There is never a separate ARM edition.

**Can I use it on Fedora or openSUSE?** Not yet. The package manifest is base-agnostic by
design, but other backends come only after both install paths are stable on Debian.

## How patina is made

patina is made by [Richard Kaufmann](https://github.com/richardkfm), its one maintainer,
in Germany, and co-authored by Claude, Anthropic's AI, through Claude Code: nearly every
commit says so in its `Co-Authored-By` line. Richard decides what goes in, reviews each
change before it is merged and runs patina on real machines, an HP EliteBook 845 G7
among them; every change also passes CI on x86_64 and aarch64. The test rounds in
[docs/test-round.md](docs/test-round.md) are run by AI testers, and that record says so.

## Credits

patina owns the polish; nearly everything under it is the work of other people, and we
are grateful for it. Thank you:

- **Debian** and its developers, for the base and nearly every package, and **KDE**,
  for Plasma and its apps.
- The apps: Nextcloud; Euro-Office (IONOS, Nextcloud and their European partners) and
  ONLYOFFICE, which it is built on; Mozilla's Firefox and Thunderbird; Element;
  KeePassXC; kitty; Zed; kew; ncspot; Telegram; Vesktop; Signal; LocalSend; OBS Studio;
  ArtCraft; and the terminal's tools: fish, starship,
  bat, eza, fzf, ripgrep, lazygit, btop, zoxide, atuin, delta, Neovim and fastfetch.
- The AI agents: [opencode](https://opencode.ai) (Anomaly, the team behind SST) and
  [Hermes Agent](https://github.com/NousResearch/hermes-agent) (Nous Research),
  [Ollama](https://ollama.com), and [Anthropic](https://www.anthropic.com) for Claude,
  which helped write patina, and for Claude Code and Claude Desktop.
- Artwork and type: Google DeepMind and Domhnall Malone for aurora's two wallpapers
  (on Pexels), the Papirus Development Team for the icons, Paul D. Hunt for Source
  Sans 3, Philipp Nurullin and Konstantin Bulenkov for JetBrains Mono, and Jonathan
  Barnbrook and Julián Moncada for Sora.
- Flathub, Pexels and GitHub, for carrying the apps, the pictures and the code.
- [CachyOS](https://cachyos.org) and [Omarchy](https://omarchy.org), which inspired
  it: CachyOS the system tuning patina copies as configuration, Omarchy the polish,
  the quick branded install and the update model.

The whole list, with what each one is for and a link, is
[`docs/credits.yaml`](docs/credits.yaml). On a patina desktop `patina credits` prints
it, Plasma's About this System points to it, and the installer thanks them all on its
last slide. Someone missing? A pull request adds them.

## Contributing

Test reports, theme packs and fixes are welcome; [CONTRIBUTING.md](CONTRIBUTING.md)
says how, and [SECURITY.md](SECURITY.md) how to report a vulnerability. Questions and
ideas go to [Discussions](https://github.com/patina-os/patina/discussions).

## License

GPL-3.0-or-later for everything in this repository. Theme artwork may carry its own
license, declared in each theme's `theme.yaml`.
