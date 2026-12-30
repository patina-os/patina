# CLAUDE.md

Context and rules for anyone, human or Claude, working in this repository. Read it fully
before changing anything. The README is for users; this file is for contributors.

## What patina is

An OS based on Debian, built as a polish layer for KDE Plasma: themes, cross-app
consistency, curated defaults, agent CLIs and a free-software, EU-sovereign app stack.
Delivered as a layer on stock Debian (Path A: `git clone` plus `patina install`) and as
a live image that only automates Path A (Path B). Inspired by Omarchy's polish, its
quick branded install and its update model, not by its tiling UX, kernel or package
repository. Not a fork of Debian, and no packages, repository or kernel of its own.
Publicly it is "an OS based on Debian", in the README, on the landing page and its press
page and in directories such as DistroWatch (December 2026, a decision of the
maintainer's, in place of "not a distribution", which read as "not something to
install"). The README's "How patina is made" says that nearly every commit is
co-authored by Claude.

Maintainer: one person, a few hours a week. Community contributions are mostly theme
packs. Audience: developers and privacy-minded users in the EU.

## Decisions already made (do not re-litigate)

- Desktop: KDE Plasma first. Hyprland is a possible later add-on, so themes and
  keybindings are desktop-agnostic data rendered per desktop (`desktops/`).
- Base: Debian stable (Debian 13 "trixie" today) is the first and reference base. It
  replaced openSUSE Tumbleweed before anything shipped: third-party installers, vendor
  packages and manuals assume apt, and Debian serves the three top priorities at least
  as well. openSUSE is a possible later base; its backend file stays as untested data.
  Fedora possible later, not a priority. Ubuntu (snap) and CachyOS were rejected.
- Priorities, in order: free-software purity, hardware and ARM reach, lowest maintenance
  burden, package freshness.
- Sources: Debian's `main` archive first (plus `non-free-firmware` for firmware only, the
  same blobs every base ships), Flathub for GUI apps we do not track, upstream installers
  (npm, uv, a release binary, an upstream's own signed apt repository for an opt-in
  tool) for the agent tools and for the Go `yq`, which Debian does not package, and the
  tagged release of patina's own kortex through its install script (the `git` method).
  An
  upstream's signed apt repository may serve a default only when the software is free
  and neither Debian's archive nor Flathub carries it (Euro-Office today); the recipe
  moves to Flathub as soon as Flathub carries it. An opt-in app that is free and that
  neither Debian's archive nor Flathub carries may come from its upstream's release
  (the ArtCraft Launcher, chosen by the maintainer in October 2026); it too moves as
  soon as one of them carries it. Opt-in tools that wait for a package instead: cliamp; spotify-player (its
  release ships tarballs only, and the `binary` method takes one file; ncspot is the
  Spotify client meanwhile). Deferred in November 2026: Lex (`richardkfm/lex`, a
  terminal after Rex in aurora's look), until it carries a licence and an arm64 build,
  and until patina decides whether a release the maintainer builds counts as an
  upstream.
  Deferred in October 2026, to decide later: FileAction (MIT, Metamorfolog/file_action,
  a converter on a radial wheel) as an opt-in app from its release. Its release ships
  only an x86_64 tarball (no aarch64, and the `binary` method takes one file, so it
  waits for an arm64 build and an AppImage upstream), it does not update itself on
  Linux, and its Office conversions need LibreOffice beside Euro-Office.
- App stack: Nextcloud client, Euro-Office (the AGPL fork of ONLYOFFICE by a European
  consortium, from Nextcloud's signed apt repository until Flathub carries it), Thunderbird,
  Element, KeePassXC, kitty as the terminal (Ghostty once Debian carries it), Firefox ESR
  (its telemetry, Pocket and sponsored content off by policy), Okular, Gwenview and
  Haruna and the developer tools from Debian's archive, all in the default desktop
  bundle; the opt-in `headstart` bundle is a power user's first day (November 2026, in
  place of `extras`, Zed and Tauon, whose runtimes added over 2 GB): Zed, kew (music in
  the terminal, from Debian, in Tauon's place) and ncspot (Spotify in the terminal),
  Telegram, Vesktop (a free Discord client with an arm64 build; Discord's own is
  proprietary and amd64 only), Signal, LocalSend and OBS Studio. All are free clients,
  but the services behind them are not European, so none is a default and Element
  stays the messenger. The
  `minimal` bundle (kitty and Firefox ESR) is the small alternative to desktop; the look
  (fonts, icons) is part of base, so every install has it. The ArtCraft suite (free,
  alpha counterparts of Adobe's and Microsoft's apps) is the opt-in `artcraft` bundle:
  its launcher, which installs and updates the apps the user picks. Gaming is not a
  focus. Agent tools (Claude Code, Codex CLI, opencode, Claude Desktop, Ollama) are an
  opt-in bundle because most of them are proprietary; Ollama is the local backend they
  point at, and their desktop integration is a shortcut and a terminal profile, as data.
  The app bundles, the theme and the AI agent are questions of the install and pages of
  the installer, so the image's first boot asks nothing more but the user's password,
  which sudo asks for there as on Path A (accepted in November 2026). A cloud agent's
  provider and key are asked by neither the install nor the first boot: the welcome's
  first step at the next login asks them, as `patina ai login` does (November 2026,
  after the key prompt on tty1 proved unfit for most users). The AI agent: opencode, a
  free agent, with a model Ollama runs on the machine, with a cloud provider the user
  picks (European ones first, the key in opencode's own login; then the user's own
  OpenAI-compatible API, its address and key asked and its model picked from the list
  it gives, and Big Pickle, OpenCode Zen's free model, opt-in and never preselected,
  to try the agent without a key; November 2026) or none (the default:
  the agent is opt-in, `patina ai on` turns it on later), as the `ai-local` and
  `ai-cloud` bundles. A US provider (Big Pickle, Anthropic, OpenAI) says in its name
  that what is asked leaves the EU, with a `note` the install and `patina ai` say; a
  local model under 14B parameters is marked `small`, with a hint and a note that it
  errs more often: warnings only, no extra question (November 2026). Hermes Agent
  (MIT, Nous Research) is the second agent, chosen at the same question, as the
  `hermes-local` and `hermes-cloud` bundles: from its own
  installer pinned to a release (it refuses to be built as a package), Mistral through
  its OpenAI-compatible API, the user's own API, then Anthropic and OpenAI as its cloud
  providers, its approvals manual, `defaults/agent.md` (and after it the user's own
  `~/.config/patina/agent.md`, `patina ai prompt`) as its `agent.environment_hint`, its own
  extras (messaging, memory, scheduler) left to `hermes setup`; it asks first only
  before what it counts as dangerous, and the README says so (October 2026). opencode
  asks before every change
  (`defaults/apps.yaml`) and reads `defaults/agent.md`, then the user's own instructions
  (`~/.config/patina/agent.md`, in addition, never in place of patina's; November 2026).
  One yes for the rest of a task is the user's own choice and off until they make it
  (`patina ai handover on`, the welcome's AI menu, a row of kortex's; November 2026,
  after the design study kortex keeps in `docs/design/`): with it a question in the
  palette has "Allow the rest of this task", which kortex answers the later steps of
  that one request with, never what deletes, runs as root, installs or changes a
  service, and the answer lists what ran so. It is not a default, and no level that
  changes something without any yes is offered: a yes that covers steps not seen yet
  is what sets opencode apart from Hermes, and kortex's list of what still asks
  matches a command's shape, not its effect. Either agent runs what needs
  root with `sudo -A`, through a password dialog in the theme's colours that a
  notification opens, so it never takes the keyboard by itself, and one password covers
  every sudo of the user's for sudo's timeout (`/etc/sudoers.d/patina-agents`, with an
  AI or agents bundle), where Debian asks per terminal and the agent has none
  (November 2026, after a change of GRUB's boot order asked more than ten times; that
  Hermes then runs a plain `sudo` unasked in that time is accepted). The services it works
  with are MCP presets (Linear, Notion, GitHub, Nextcloud), off until `patina ai
  connect` turns one on (Nextcloud's server pinned and limited to calendar and tasks,
  contacts, notes, shares and files, its reads by exact name, after the test round of
  30 November 2026); a token is asked for on a terminal and kept in a file only the
  user can read (October 2026). A service's tools that change something ask first, as
  a command does, through rules `patina ai connect` and the install write for every
  server; the ones a preset names as reading only (`reads`) do not, and neither do
  commands that only look, a list in `defaults/apps.yaml` (November 2026, after a test
  run in which a diagnosis asked up to twenty times and a service's change not once).
  With Hermes the same holds through a hook of its own before every tool of a service
  (`patina ai gate`), the one place where patina makes Hermes ask more than it does by
  itself (November 2026, after it changed services thirteen times without a word).
  Its place in the command
  palette is kortex, a KRunner runner kept in a repository of its own
  (`patina-os/kortex`), which may use what patina's tooling may not (it is Python);
  every AI bundle installs its tagged release, pinned in `manifest/upstream.yaml`. Any
  search in the start menu ends with asking the agent (search, ask, fix), which hands
  it to the command palette; the menu's "Search…" is libplasma's and stays (October 2026).
  That row says kortex ("Ask kortex: …"), and so do the first entry of the menu's AI
  folder, the conversation (`kortex ›`) and the notifications, whichever agent answers;
  the agent is named once, as a detail, in the palette's hint and the row that says how
  long (November 2026, after the palette's field said opencode and KRunner's label
  beside the row kortex; it named the agent before), and a name of the user's may take
  kortex's place later. No `ai` to type (November 2026, after the first run on real
  hardware): any search in the command palette ends with that row too, first when it
  reads as a question; Meta+A (the `ask` action, the AI folder's entry) opens the
  command palette on the agent alone and Meta+Shift+A the panel. While the agent
  works, the palette's row that says so is one line, so its window holds still: how
  long it has been at it and what it wrote, thought or does last; the answer comes
  once it is done (November 2026, after the window grew and shrank with each refresh
  as the answer streamed into one row). With the palette closed a notification
  follows the request to its answer. The palette is a conversation, as in a chat: no
  row per step, and a row that asks in the agent's own words, `agent.md` telling it
  to explain each change first; a command that deletes, runs as root or the like
  shows under the words, since the test run saw words that were wrong, and a step
  not explained shows as its command. The steps are in the panel: the agent's own
  interface on the conversation in a terminal kortex docks at the screen's right
  edge, full height and a fifth of the width (480 to 720 px), above other windows, so
  the user works on beside it; Meta+Shift+A and the palette's Show what the agent
  does open it (November 2026, chosen by the maintainer after the agent test).
- Look: the default theme is aurora, made for OLED screens (October 2026, after the
  redesign whose eight directions `docs/design/futures.html` keeps): true black with
  panels one step above it, neon green as the accent and violet as the second colour.
  Its wallpaper is a Google DeepMind visualisation from Pexels (`deepmind.jpg`, under
  the Pexels licence, credited in `themes/aurora/README.md`), and the light mode's is
  a white one of the same series (`deepmind-light.jpg`): the two third-party
  wallpapers, chosen by the maintainer in October 2026; a contour map that glows green
  at the summit and turns violet at the edges is the second (SVG in the theme,
  rendered at apply time, licensed with the repository).
  Dark is the default mode; aurora carries a light mode as data (a `light:` block),
  switched with `patina theme mode`, and the boot menu, the installer, the splash and
  the login screen and the lock screen stay dark in either. datum (graphite, ice, coral) stays as an
  option; amethyst, the first theme, was removed in October 2026. No other third-party artwork. Artwork drawn by a
  script is committed as the SVG it produced, never with the script. The `agent`
  shortcut opens opencode by default (`defaults/settings.yaml`), the free one of the
  agent CLIs. One look from the boot menu to the desktop: the installer, the boot
  menu, the boot splash, the login screen and the Plasma splash take their colours from the default
  theme's palette at build or apply time, never by hand; the words are set in Source
  Sans 3, details (versions, hostnames, progress, terminals) in JetBrains Mono, the
  wordmark and the installer slides' headlines in Sora (`fonts.display`), all from
  Debian's archive. The boot menu, the installer's welcome page and its slides show
  the name in block letters (`branding/export/`); the slides are a tour of patina in
  the landing page's dark style, with no theme artwork (October 2026). An installed
  system's boot menu has the live image's look (GRUB's theme, `defaults/boot/grub/`,
  in JetBrains Mono through grub-mkfont) and names its entry "patina / Debian 13
  GNU/Linux" (November 2026, in place of Debian's look and name): only for
  grub-mkconfig, which writes the menu, since grub-install and Debian's packages take
  the name's first word as the folder on the EFI partition, which stays `debian`, where
  Debian's signed GRUB reads its configuration. The mark is text: a summit drawn as
  contour rings with the letters of patina (i, t, n, a), the word itself as the summit
  line and the survey point ▲. `branding/logo.txt` holds it for fastfetch and the
  console, `branding/wordmark.txt` the name in block letters for `patina help` and
  the install questions, outlined in `branding/export/` for the README's header and
  the installer's welcome page; `branding/wordmark.svg` sets the mark beside patina
  for the other screens, `icon.svg` and `icon-small.svg` are the mark as large and
  small icons; the Plasma splash shows the mark alone (`icon.svg`, November 2026).
  The desktop's icons are Papirus as Debian ships it, its
  folders recoloured to the theme's accent and every app's icon a monochrome glyph in
  the text colour, all at one height, by the renderer (an app's own glyph where its
  package ships one in white and black, Claude Desktop's spark from its tray icon,
  taken from the installed app and never kept in patina; November 2026); kitty is the one see-through
  window (other apps stay opaque); the start menu and the other panel popups carry a
  slight grain. The brand's colours (deep violet, violet, lavender, white, and green
  for the ▲) are aurora's and do not follow a theme; on a light ground the terminal
  prints the marks' letters black and the ▲ in aurora light's green (October 2026),
  and the rings in darker shades of their violets, the palest at 3:1 (November 2026).
  The desktop's shape is a bar along the bottom edge (never floating: a floating bar
  jumps when a window is maximised) with the start button alone in its centre and the
  task icons at its left end, new windows centred at one size and the command palette
  in the middle of the screen. The start menu opens centred above its button, so in
  the middle of the screen's width (October 2026): Plasma places a popup over its
  button itself and no KWin rule can move it, so the Windows 11 arrangement, the
  button leading the task icons in the centre, put the menu left of the centre. That
  arrangement stays an option (`panel.layout: grouped`), with `start_menu.position:
  center` for a menu in the middle there too: a KWin script of patina's own
  (`desktops/plasma/templates/start-menu.js`), desktop data like the layout script and
  the one KWin script patina keeps, moves it (October 2026). Plasma's Application
  Dashboard, full screen and centred, dark over either mode, stays an option too. The menu's
  background is frosted glass the wallpaper's colours glow through, almost borderless
  (November 2026, after CachyOS's menu), its category icons in the accent,
  the apps' glyphs in the bar and the menu and the labels in the text colour; its
  search field a faint veil the accent outlines only while it is used, and its header
  and footer the same glass, without Breeze's bands (November 2026); all are
  knobs in `defaults/settings.yaml`. The glass is one pane, the grain on its edges as
  on its centre, without a frame inside it (November 2026, after the live test of
  0.1.0-alpha.17). The bar pins the files, the browser and the terminal; the menu's
  favourites are patina's with Firefox ESR and Dolphin, without Plasma's own. Firefox
  ESR is the default browser while none or Konqueror is set, and Konqueror, which
  Debian's Plasma recommends, stays installed but hidden from the menu (November 2026,
  a decision of the maintainer's). The user's
  picture is the small mark (`icon-small.svg`) while it is Debian's.
  The boot splash is Plymouth's two-step module, from Debian's `plymouth` and
  `plymouth-themes` in the base bundle and the live image (November 2026): the
  characters of `branding/logo.txt` arrive as the machine boots, the outer rings first,
  each at a time of its own, like a cloud condensing into contour lines, then the word
  types itself in and the ▲ lights up; pictures only, drawn by `render_boot_splash`
  (`lib.sh`) from the templates of `defaults/boot/` at install and image build time,
  with the disk password prompt in the same look. SDDM starts once Debian's
  `plymouth-quit` has quit it, so a moment of black shows between; it does not keep
  its last picture (`--retain-splash`), because that leaves tty1 in graphics mode,
  where the kernel ignores the switch to the VT SDDM's X takes, and the screen stayed
  black (0.1.0-alpha.7). The installer screen keeps it (`patina-ui.service`), and the
  first boot's tty1 step quits it first.
  No automatic tiling on Plasma: that would need a KWin script Debian does not package; a tiling desktop
  is the Hyprland add-on.
- Speed: the system tuning CachyOS ships as configuration (zram, I/O schedulers, memory
  sysctls, journald and systemd limits, boot) is copied as data for every install, kept
  under `defaults/system/`; its kernel, rebuilt packages and own repository are not.
  Plasma-side speed settings are curated defaults like any other.
- Install model: per user, Omarchy-style. Clone at `~/.local/share/patina`, symlink
  `~/.local/bin/patina`, state in `~/.local/state/patina/`. `PATINA_PATH` overrides.
- Updates: `git pull` plus versioned migrations (`migrations/`), then an unattended
  `patina install` of the bundles installed on the machine, so an update ends where a
  fresh install does (October 2026).
- Onboarding: KDE's Welcome Center stays off (its daemon module, in `kded5rc`) and out
  of the start menu (`start_menu.hidden`), with its Konqi and Debian's name. patina's
  welcome (`patina welcome`) opens at every login until its "Don't open at login" is
  picked (November 2026, after it opened at the first login only), in kitty beside
  btop as on the README's picture of the desktop, and from the start menu: the basic
  onboarding first (`setup`, a menu of its own: the AI agent, in a menu of its own with
  the agent, its provider's login, its services, the user's instructions and one yes
  per task, so none reads as
  Nextcloud's or an internet provider's; your cloud data, Nextcloud today; your
  password manager, KeePassXC today; your mail, Thunderbird; git and an SSH key; a
  provider list appears in a step once it has a second provider; November 2026, mail
  and git after the test round of 30 November; your phone, KDE Connect, which pairs
  it over the local network with no account and no server, in no bundle (Debian's
  Plasma brings it by a Recommends; its daemon starts at login only once the step was
  picked, December 2026, and the step installs it where it is missing), `manifest/steps.yaml`, the phone app's
  page as a QR code, the pairing asked from the welcome with the key both screens
  show, and the agent told how to send a file to it; December 2026, a decision of the
  maintainer's, for those who come from Windows' Phone Link or Apple's Continuity),
  saying so while a cloud agent is not
  logged in; then the bundles the machine lacks with the agent tools among them as AI dev tools, "Theme,
  update and check" (`patina theme`, `patina update`, `patina doctor`, in a menu of
  its own), and the first keys. Nextcloud is the client's own wizard with the address
  the welcome asks filled in, so the client logs in through the browser and asks what
  to sync, and KeePassXC opens the `.kdbx` found in the client's sync folders, one
  picked with kdialog or a new one made in the first sync folder; then KeePassXC starts
  at login in the tray, locks when idle and fills logins in Firefox ESR through
  KeePassXC-Browser, which Firefox's policies install while they turn off Firefox's
  offer to save a login (30 November 2026, a decision of the maintainer's after the
  test round, in place of "nothing else of either app's is set"). The mail step opens
  Thunderbird's own wizard and, with a Nextcloud account, adds its calendar and
  contacts to Thunderbird's profile while Thunderbird is closed; the git step sets the
  name, e-mail and `main`, and makes an SSH key with a passphrase the user types. Other
  clouds may follow, and KeePassXC as the desktop's password store in KWallet's place
  waits for a test on real hardware, since every login KWallet holds is asked for
  again.
  Its window is as large as its halves need, in characters, which the desktop's size
  for new windows leaves alone, so btop always draws (November 2026); a screen too
  small for both halves gets a window that fits it, the welcome alone. The AI and app
  steps run `patina ai` or `patina install`, which ask as always, and a shell takes the
  welcome's half when it ends; btop is in the minimal bundle for it (November 2026).
  Every list of the welcome, of `patina ai` and of `patina install` goes one question
  back with Ctrl+C or its last line, "← Back" (on the welcome's menu, "← Close the
  welcome", in its window with "· a terminal stays here"; on the install's first question, leaving without a change), and typing
  narrows it: `pick` in `lib.sh`, gum's filter list, since Debian 13's gum (0.14.4)
  ignores Esc in its plain lists and yes/no questions, and Esc did not leave the filter
  list either on real hardware; Ctrl+C is a key in gum's raw mode, and a line under
  each list's title names it beside ↑↓ and Enter (November 2026). pick preselects
  nothing, so what the machine has is marked "(now)" and the install's bundles are a
  list whose lines Enter turns on and off, an installed one a fixed line, since nothing
  installed is removed. The welcome shows the Nextcloud and KeePassXC
  steps on every machine and installs the client first where the desktop bundle is
  missing, and names the patina version running under its wordmark; every line of a
  list is one line, cut with "…" where the terminal is narrower (November 2026).
  Its icon is a checklist glyph of its own, not the start button's mark, which it
  carried until the first run on real hardware took one for the other (November 2026).
- Image: a small live image built with Debian's live-build, with Calamares as the branded
  installer. The live system carries only the installer; Plasma and the base packages
  are fetched from Debian's mirrors during the install, so the image stays under one
  gigabyte and the installed system is current. Built in GitHub Actions, booted in QEMU
  in CI, published as a GitHub release asset only after that boot test and one manual
  install check; the arm64 image goes out with an alpha before its own (0.1.0-alpha.15,
  November 2026, a decision of the maintainer's), so that the testers who run that
  install get it, and the release's notes say so. Secure Boot through Debian's signed
  shim, GRUB and kernel. First boot runs the same `patina install` as Path A. The arm64
  image boots the laptops whose
  firmware gives Linux no description of the hardware (the Snapdragon X Elite ones;
  November 2026, a decision of the maintainer's, in place of "the image cannot boot
  them", so that a tester needs no Debian written by hand; the 8cx Gen 3 ones, such as
  the ThinkPad X13s, since the ARM test round of December 2026): its kernel is the one
  of `trixie-backports`, on every arm64 install, since Debian 13's is older than these
  laptops, and so is their firmware, pinned by the image and by the device's files
  alike; its boot menu has an entry per model, from the device's data, which loads
  the model's device tree (Secure Boot off, since GRUB loads none while it is on); and
  its installer writes the device's system files and the tree's name to the disk,
  because the first boot, where Path A would write them, cannot happen without them.
- The legend: a workplace's values for the steps patina has (its Nextcloud, mail
  domain, where an SSH key goes, VPN files, bundles, the agent's services), in one YAML
  file a team shares and `patina legend <file>` takes (December 2026, a decision of
  the maintainer's: nothing between a wiki page and fleet management did this for a
  Linux desktop). It is inside patina, as data and a thin command, since its steps are
  the welcome's. A legend holds no command, password or key and never turns on an AI
  agent, which stays the user's choice (no AI bundle, and not the agent tools either); every step still asks; and it is a local file,
  never an address patina fetches. A team's own legends live outside patina. The
  welcome's onboarding offers it first, as "Use your workplace's setup file": legend is
  the format's name, not a word a new user knows.
- Try patina for Windows: TryPatina.exe (`patina-os/win-emulator`, Go, GPL-3.0-or-later)
  sets up stock QEMU from winget on the Windows Hypervisor Platform, asks in a setup
  window what the installer asks (the account; the language, keyboard and time zone,
  taken from Windows; the installer's own pages, published as `patina-setup.json`),
  downloads the released disk image, checks it against `SHA256SUMS` and boots it under a
  layer for the machine's changes (November 2026, after the installer in the VM lost its
  network twice and stock QEMU hung: Try Omarchy's way, without its patched QEMU). The
  disk image (`iso/disk/`, amd64 only) is the system the installer leaves, built in CI
  from the same lists, without an account and without firmware; its first boot sets the
  account up from the answers QEMU hands over, then runs Path A as always. Installing
  from the ISO with the installer stays, from the launcher's menu and for a release
  without the disk. The VM is a device (`devices/try-patina-windows/`), detected by the
  product name the launcher gives it: the disk's first-boot step, spice-vdagent for copy
  and paste and the Plasma X11 session first, because spice-vdagent shares the clipboard
  only there, and GRUB at the display's 1920x1080. The machine draws on its CPU and
  is slow; patina keeps its look there all the same (November 2026, a decision of the
  maintainer's, in place of a plainer desktop in the machine): a device may replace
  only two settings nobody sees, the size wallpapers are rendered at and the file
  index (`settings` in its `device.yaml`), and the launcher's setup window and the
  welcome say that patina is faster on a PC, from the image. No GPU in the guest
  while that needs a patched QEMU.
- Privacy by proof (December 2026, a decision of the maintainer's): patina says what
  leaves the machine, and does not claim that nothing does. `defaults/connections.yaml`
  lists each server the software patina installs talks to, with who runs it, where, why
  and how to turn it off, also where the answer is a US company; `patina privacy` shows
  the entries of the machine. An entry comes from a recording or from the software's own
  files, never from memory. No firewall per app by default: OpenSnitch asks at every new
  connection, and Debian's maintainers look for help with it.
- 0.1.0 is for PCs first (December 2026, a decision of the maintainer's): the arm64
  image goes out with it as a preview, since its runs wait for hardware.
- ARM: aarch64 is first-class from day one. An "ARM version" is a tested-hardware list
  plus device glue under `devices/`, never a separate release or branch.
- License: GPL-3.0-or-later. Theme artwork may carry its own license (`artwork_license`).
- Data format: YAML, parsed with the Go `yq` (mikefarah). Debian's `yq` package is the
  Python jq wrapper and must not be used.
- The name is final: patina. The 21 it once carried was dropped in October 2026.
  The GitHub account is `patina-os` (renamed from `patina21` in October 2026, before
  anything was shared); kortex's D-Bus name is `io.github.patina_os.kortex` since its
  0.1.2.

## Principles (non-negotiable)

1. Own the UI, own nothing that gets CVEs: no kernel, no rebuilt packages, no own package
   repository, no own binaries. Every package comes from Debian's archive, Flathub or an
   upstream installer. Security is the base's job.
2. Data over code: themes, keybindings, package lists and the installer's configuration
   are data files. Scripts are thin, bash, shellcheck-clean. Prefer configuration over
   software we must maintain.
3. Base-agnostic layer: a package manifest with per-backend mappings (apt first; zypper
   kept as data; dnf, pacman later). Nothing is architecture-specific outside `devices/`.
4. Updates are `git pull` plus versioned migrations.
5. The image contains no logic of its own; it only automates the stock-Debian path. If
   Path A and Path B diverge, Path A wins. The one exception is the boot of a laptop
   that needs a device tree (`iso/README.md`): the image carries out the device's data
   before the first boot, and Path A writes the same files.
6. Every design choice must reduce ongoing work for one person.

## Never

- build or rebuild packages, add a package repository of our own, commit executables or
  firmware, patch a kernel, add out-of-tree modules
- add architecture- or device-specific code or data outside `devices/` and the
  per-architecture package lists and build settings under `iso/live/arch/`
- add proprietary software, US cloud services or snap as defaults
- put logic into the image that Path A does not have, beyond the boot files of a laptop
  that boots with a device tree, which come from `devices/` as data
- add a dependency beyond bash, coreutils, git, `yq` and what the base ships without a
  line in `manifest/` and a reason in the commit message
- add abstraction layers, plugin systems, frameworks or a second language for the tooling
- write "Debian patina", "patina Linux" or `Patina`
- paste the logo into a script or redraw it; `branding/logo.txt` is the only copy of the
  mark, `branding/wordmark.txt` of the text wordmark and `branding/wordmark.svg` of the
  typeset one (it and `icon.svg` repeat the mark's characters, changed together with
  `logo.txt`); scripts print or copy them (`print_logo` and `print_wordmark` in
  `lib.sh`, the image build and the renderer copy the SVG, `render_boot_splash` draws
  `logo.txt` as the boot splash's pictures). `branding/export/` holds
  `wordmark.txt` drawn as outlines (SVG, for places without its fonts) and every mark
  as PNG and JPG for places outside patina (`branding/export/README.md`), derived from
  them and drawn again when one changes

## Repository map

| Directory | Holds |
|---|---|
| `bin/` | the `patina` entry point; `bin/patina-<cmd>` per subcommand, thin bash; `lib.sh` holds the few functions they share, among them the theme loader and template filler the renderers and the image build use |
| `branding/` | the marks as data: `logo.txt` (the mark) and `wordmark.txt` (the name in block letters) are what scripts print, `wordmark.svg` (the mark typeset beside patina), `icon.svg` and `icon-small.svg` what screens show; `export/` the block-letter name as outlined SVG, and every mark as PNG and JPG up to 2048 px, shown in its README |
| `themes/` | theme packs as data; `_template/` is the skeleton |
| `defaults/` | desktop-agnostic keybindings and curated settings; `apps.yaml` the settings merged into apps' own files; `services.yaml` the services the AI agent can connect to (MCP presets); `connections.yaml` the servers the installed software talks to (`patina privacy`); `legend/` the format of a workplace's legend, as a template (`patina legend`); `agent.md` the AI agent's standing instruction; `system/` the system tuning files and Firefox's policies; `boot/` the boot splash, Plymouth's two-step theme as templates the mark is drawn into, and `grub/` the boot menu's GRUB theme |
| `desktops/` | per-desktop renderers (templates, an `actions.yaml` for the keybindings, Plasma's `icons.yaml` for the folder colours of an icon theme, one `apply.sh`) and the headless session the desktop workflow screenshots (`screenshot.sh`); Plasma's `askpass.sh`, the AI agent's sudo password dialog; `plasma/` first; `terminal/` renders the terminal and its tools for every desktop |
| `manifest/` | bundles, backends, upstream recipes and what a step of the welcome installs when it is picked (`steps.yaml`): everything that gets installed |
| `migrations/` | timestamped, idempotent update steps |
| `devices/` | the only place for device- or architecture-specific files: what a device is and needs, the system files `patina install` writes on it, the two unseen settings it may replace, the line the welcome says on it, and for a laptop that boots with a device tree its entries in the arm64 image's boot menu |
| `iso/` | live-build configuration, Calamares configuration and branding, the templates `iso/live/assets.sh` renders from the theme (installer artwork, icons and stylesheet, the live system's fonts, the Wi-Fi step's terminal), with the boot menus of `defaults/boot/grub/`, first-boot unit, QEMU boot tests (Phase 3); the arm64 image's kernel settings (`live/arch/`) and the installer step for laptops that boot with a device tree; `disk/` Try patina's disk image and the installer's pages for its setup window |
| `docs/` | the pages the README links for users: the AI agent (`ai-agent.md`), the welcome and a workplace's legend (`welcome.md`), what leaves the machine (`privacy.md`), the look and the keys (`look.md`), the bundles and where apps come from (`apps.md`), the FAQ (`faq.md`); roadmap, branding and trademark rules, tested hardware, `credits.yaml` (the people and projects patina is made of: `patina credits`, the installer's last slide and the README's Credits section), the manual VM run that closes Phases 1 and 2 (`vm-run.md`), the manual run on a Snapdragon X Elite laptop that Phase 4 needs, Debian written by hand beside Windows and then Path A (`x-elite-run.md`), the record of the AI agent's test run of November 2026, with opencode and Hermes side by side and what is still open (`agent-test.md`); the record of the test rounds run by `.claude/workflows/testround.js`, newest first, what each found, changed and left open (`test-round.md`); `design/` keeps design explorations as self-contained HTML pages (`futures.html`: the eight directions of the 2026 redesign, candidates for more themes; `phone-step.html`: a drawn mock of the welcome's phone step as an animation, with its recordings `phone-step.gif`, which `docs/welcome.md` shows, and `phone-step.mp4`); `screenshots/` holds the installer, desktop, start menu and command palette screenshots the README shows, as WebP, taken by the image's boot test and by the desktop workflow's headless Plasma session, refreshed per release |
| `.github/workflows/` | lint (shellcheck, yamllint), smoke (Debian containers, x86_64 and aarch64), desktop (Path A plus a Plasma X11 session on a virtual framebuffer, screenshots), iso (build, boot test, Try patina's disk image built and booted, then started twice behind patina's boot splash, release; a release has both images and the amd64 disk, the arm64 image before its manual install check), release (run by hand: tags `main` as `v<version>` once `CHANGELOG.md` has the section and lint and smoke passed, and starts iso on the tag) |
| `.claude/` | the test round for Claude Code: `workflows/testround.js`, testers for onboarding, daily use, the look and kortex with a real model (or, with `set: 'work'`, for getting work-ready: cloud, passwords, mail, office, a developer's first day, kortex on work tasks; with `set: 'arm'`, for ARM: Path A and the bundles on arm64, the arm64 image, Snapdragon, Raspberry Pi and ARM virtual machines; with `set: 'speed'`, for the desktop's latency and user paths: login, the shell, patina's commands, kortex, everyday tasks and the first day), their findings merged and checked by a skeptic per repository; `testround/machine.sh` the Debian 13 containers they test in (Plasma, Path A, kortex from the working tree beside this one; arm64 ones under qemu-user with `TR_ARCH=arm64`) and, for the work round, a Nextcloud and a mail server beside them |
| `CONTRIBUTING.md`, `SECURITY.md` | how to contribute (test reports, themes, fixes, the checks before a pull request) and how to report a vulnerability privately |
| `.github/ISSUE_TEMPLATE/` | the test report form testers fill in after a run of `docs/vm-run.md` or `docs/x-elite-run.md` |

Each directory's README is the authority on its file format.

## Naming

- `patina`: always lowercase, also at the start of a sentence. Command: `patina`.
- Environment variables: `PATINA_` prefix. State and config directories: `patina`.
- Files, directories, themes, devices, bundles: lowercase kebab-case.
- Scripts in `bin/`: `patina-<cmd>`, no extension. Other scripts: `.sh`.
- Data files end in `.yaml`; GitHub workflows and issue forms keep GitHub's `.yml`; Calamares keeps its
  `.conf` and `branding.desc` names and live-build its `.list.chroot` names, because the
  tools require them. They are YAML all the same and are linted as such. The arm64
  image's apt pin and live-build options (`iso/live/arch/arm64.pref.chroot`,
  `arm64.lb-config`) are plain text in the formats apt and `lb config` read. The files under
  `defaults/system/` and `devices/*/system/` are the exception: sysctl, udev, systemd
  and SDDM files named by their destination (Firefox's policies are JSON), excluded from the YAML checks; so is `defaults/agent.md`, the agent's
  instruction in Markdown, which opencode reads.
- Entries starting with `_` are templates; tools skip them.

## Coding conventions

- Bash only. First line `#!/usr/bin/env bash`, second line
  `# SPDX-License-Identifier: GPL-3.0-or-later`, then a one-line purpose comment, then
  `set -euo pipefail`.
- shellcheck-clean, with no disabled warning unless a comment says why.
- 2-space indent (`.editorconfig`), `[[ ]]`, quoted variables, `local` in functions, no
  `eval`, no `curl | sh` except an upstream installer listed in `manifest/upstream.yaml`.
- Idempotent: every script may run twice without harm. Check before changing.
- `sudo` appears only in backend commands from `manifest/backends/`, never elsewhere.
  System files are written only through that path (`system.write`, or
  `system.write_script` for one that is executable in the checkout; sudo's own,
  under `sudoers.d/`, by `system.write_private` once visudo has read them, and a
  file only bundles the machine lacks name is removed by `system.remove`), only from
  `defaults/system/` and the `system/` directory of a detected device (`devices/`), for the keyring and sources file of an `apt-source` recipe, and
  for the login screen's wallpaper and the Breeze SDDM theme's `theme.conf.user`
  (`/usr/local/share/patina/login.png`, written by the desktop renderer), and for the
  boot splash (`/usr/share/plymouth/themes/patina`, drawn from `branding/logo.txt` by
  `patina install`, only when what it is drawn from changed) and the boot menu
  (`/boot/grub/themes/patina`, drawn from `defaults/boot/grub/` the same way).
  The scripts drop the `sudo` when they already run as root (a container, first boot).
- Desktop configuration is written only by `desktops/<desktop>/apply.sh` (the
  terminal's by `desktops/terminal/apply.sh`), through the desktop's own tool
  (`kwriteconfig6` on Plasma) and only when a value differs, so a second run changes
  nothing. Generated files carry the theme's name and the renderer
  removes those of other themes.
- Read YAML with `yq`; never parse it with grep or sed. Write user config under XDG
  directories, never into the repository checkout.
- Short, obvious code beats clever code. A function used once is not a function.
- One data file per concern; no generated files committed. The exceptions are
  `docs/screenshots/`, images CI produces, committed as they come (the WebP the
  workflows encode at quality 85 beside each PNG, December 2026, so the README loads
  fast), never edited, and
  `branding/export/`, the marks drawn as pictures, drawn again when a mark changes,
  and the recordings of a mock in `docs/design/` (`phone-step.gif` and `.mp4`,
  recorded from `phone-step.html#film`, again when the page changes; December 2026, a
  decision of the maintainer's).

## Data formats

- Theme: `themes/<name>/theme.yaml`, base16 palette keys, optionally `accent` and
  `accent_alt` and a block for the other mode (`light:`). See `themes/README.md`.
- Keybindings and settings: `defaults/*.yaml`. See `defaults/README.md`.
- Packages: `manifest/bundles/*.yaml`, `manifest/backends/*.yaml`, `manifest/upstream.yaml`,
  `manifest/steps.yaml`.
  Canonical package names are Debian's. See `manifest/README.md`.
- Devices: `devices/<slug>/device.yaml`. See `devices/README.md`.
- Image: `iso/live/` (live-build lists and Calamares configuration); Try patina's disk
  image is built from the same lists (`iso/disk/`). See `iso/README.md`.
- Validate with `yq eval '.' <file>` and `yamllint .`.

## How to add a theme

1. `cp -r themes/_template themes/<name>`; set `name` to `<name>`.
2. Fill the palette (base16 keys; copying a tinted-theming scheme's `palette` block
   works), add wallpapers you may redistribute, set `artwork_license`.
3. Keep it desktop-agnostic; Plasma-only hints go under the `plasma:` key as data.
4. No scripts in a theme. If a theme needs code, the renderer is missing a feature: add it
   to `desktops/<desktop>/` for all themes.
5. Validate the YAML, add a `CHANGELOG.md` line, open a pull request. A theme kept in a
   repository of its own (`patina-<name>-theme`) installs with `patina theme install
   <git-url>`, which keeps only its data (`themes/README.md`).

## How to add a base backend

1. Create `manifest/backends/<backend>.yaml` with `os_ids`, `refresh`, `install`,
   `installed` and `map` (canonical Debian name to this backend's name, only where they
   differ). Copy `apt.yaml` as the model.
2. Do not touch the bundles: canonical names stay Debian's.
3. Add a container for that base to `.github/workflows/smoke.yml` so the bootstrap runs
   there on both architectures.
4. Document the base's status in the README table. New backends come only after Path A
   and the image are stable on Debian (see the roadmap).

## How to add a device

1. Only once the device boots Debian. `cp -r devices/_template devices/<slug>`; fill
   `device.yaml` with facts; `status: untested` is fine.
2. Express device-specific needs as data (`kernel_params`, `extra_packages`; for a
   machine that boots with a device tree, `detect_compatible` and its models' `dtb`,
   `menu` and `smbios`, `devices/README.md`). Glue scripts only when data cannot
   express it (firmware extraction), following the `bin/` conventions; they run only
   when `patina` detects that device.
3. Add a row to `docs/hardware.md`. Never create an ARM branch or a separate release.

## How to add a migration

1. `cp migrations/_template.sh migrations/$(date -u +%Y%m%d%H%M)-<slug>.sh`.
2. One change, idempotent, no prompts, a backup before any destructive step.
3. A fresh `patina install` must produce the same end state without the migration.

## Before committing

- `shellcheck` every script, `yamllint .`, `yq eval '.'` on changed YAML,
  and `bin/patina help` still works.
- Update `CHANGELOG.md` under Unreleased for anything user-visible.
- Commit messages: imperative subject under 72 characters, body explains why.
- No files outside the layout above without updating the repository map here.
