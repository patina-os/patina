# Changelog

All notable changes to patina are documented here. The format follows
[Keep a Changelog 1.1.0](https://keepachangelog.com/en/1.1.0/), and the project uses
[Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- `patina privacy` shows what leaves your machine: your setup (the AI agent, its
  services, your Nextcloud, disk encryption), the servers your software talks to, with
  who runs them, why and how to turn it off, and the connections open now. The list is
  data (`defaults/connections.yaml`), from a recording and the software's own files;
  docs/privacy.md says how it was made and what it can't tell.

### Changed

- KDE Connect stays off until the welcome's phone step is picked: hiding it at login was
  not enough, because Plasma's panel started it all the same.
- kortex 0.13.1: a sum, a conversion, a file's name or a command typed in the command
  palette no longer puts "Ask kortex" first because it has five words, and a service
  connected while opencode is busy reaches the agent once opencode answers.
- kortex 0.13.0, the fixes of the speed round of 17 December: a palette left open on a
  finished answer stops asking the agent ten times a second, a first question after
  the agent's server stopped waits a second less, requests that start with create,
  list, add and the like put "Ask kortex" first, and a refused key offers patina's
  welcome beside the login.
- From the speed round of 17 December: a `patina theme set` with nothing to do takes
  about 3 s in place of 7, because the icon theme is built only when what it is made
  of changes, and a switch of light and dark mode about 4 s in place of 9 to 13, because
  the other mode's wallpapers and icons wait in `~/.cache/patina`.
- KDE Connect, which Debian's Plasma brings, no longer starts at login until the
  welcome's phone step is picked; the step then looks for the phone by itself.
- Discover finds Flathub's apps (its Flatpak backend is in the desktop bundle), the
  welcome's "More apps" opens it for one app at a time, and docs/apps.md says how to
  add or remove one app and that Discover's updates are safe beside `patina update`.
- The onboarding lists the AI provider's login first while it is missing, and the
  welcome's close line says that a terminal stays in its window.
- kortex 0.12.0, the fixes of the test round of 8 December: an "Always allow" is kept
  by kortex and never covers a step with a redirect, a substitution or a second
  command (one let `ls … >> ~/.bashrc` run unasked); reading a key, a token or another
  program's environment says it shows passwords and keys; a key the provider refuses
  names it with the login; a question in a conversation you left is notified; a
  follow-up no longer hides the answer on its way; a Deny is said first; and a request
  sent while opencode is busy (a minute after an install) is held, not lost.

## [0.1.0-alpha.19] - 2026-12-11

### Added

- `patina legend <file>` takes a workplace's legend, one file a team shares: it
  installs the bundles it names, imports its WireGuard or OpenVPN files into
  NetworkManager (the user's own, left off), connects the AI agent's services and opens the onboarding
  with the Nextcloud's address, the mail domain and the SSH keys page filled in. Every
  step still asks; a legend holds values only, no command, password or key, and never
  turns on an AI agent. `patina legend --check <file>` only shows one,
  `defaults/legend/_template.yaml` is one to copy. The welcome's basic onboarding has
  it as its first line, "Use your workplace's setup file", with a file dialog. Tested in the round of 2 December 2026
  (`docs/test-round.md`), whose fourteen findings are fixed or recorded there; a real
  Plasma seat is still to come.
- The desktop bundle installs NetworkManager's OpenVPN plugin, for a legend's OpenVPN
  file.
- The welcome's basic onboarding connects your phone: "Connect your phone" installs
  KDE Connect from Debian when it is picked, shows the phone app's page as a QR code,
  lists the devices it finds on your Wi-Fi and pairs the one you pick, with the key
  both screens show. No account and no cloud; the menu then names the phone. The AI
  agent can send a file to it, and asks first. Tested between two Debian 13 machines;
  a real phone is still to come.

After the ARM test round of 10 December 2026 (`docs/test-round.md`):

- The ThinkPad X13s and the other Snapdragon 8cx Gen 3 machines are a device
  (`devices/snapdragon-8cx-gen3/`): the arm64 image's boot menu has a "ThinkPad X13s"
  entry, and an install adds `arm64.nopauth`, the initramfs modules the Debian wiki
  names, its firmware and the protection-domain mapper. Untested on hardware.
- The Raspberry Pi 5 is a device (`devices/raspberry-pi-5/`), from Debian's official
  13-backports Pi image, whose 7.3 kernel is the first that drives it. The Pi 4, the
  Pi 400 and the Compute Module 4 are detected now (they never were), and both Pis get
  their firmware packages, the boot splash (`quiet splash` in
  `/etc/default/raspi-extra-cmdline`, since a Pi has no GRUB), smaller wallpapers, no
  file index and a line in the welcome that a Pi is slower than a PC.
- QEMU's Arm virtual machine (UTM's QEMU mode, QEMU on a Mac or an Arm laptop) is a
  device: copy and paste through spice-vdagent, which needs the Plasma X11 session it
  starts in, and the guest agent. `docs/vm-run.md` has the steps on an Arm computer.
- The Dell XPS 13 9345 has a boot menu entry: trixie-backports carries its firmware
  but for video decoding. Ten more Snapdragon X trees of the backports kernel are named,
  without entries, since Debian has none of their firmware.

### Changed

- The README's screenshots are WebP at quality 85: 1.8 MB in place of 11.7 MB, so the
  page loads fast. The `desktop` and `iso` workflows encode them beside the PNGs they
  take, and the image build decodes the two on the installer's slides with `dwebp`.
- The README is short: the downloads first (both ISOs and TryPatina.exe, with their
  versions), then why patina, the agent, install and how to report. The details moved
  to `docs/ai-agent.md`, `docs/welcome.md`, `docs/look.md`, `docs/apps.md` and
  `docs/faq.md`.
- The README and the roadmap call patina a public preview in place of "alpha, for
  testers", lead with what was tested, an HP EliteBook and Try patina for Windows
  among it, and name what is not proven yet. The version numbers keep their `alpha`
  until 0.1.0. `docs/hardware.md` records the EliteBook's and Try patina's runs.
- patina calls itself an OS based on Debian, in place of "not a distribution"; it is
  still no fork of Debian and builds no packages of its own.
- The README leads with what patina adds: the AI assistant in the command palette,
  the guided first day, one design from the boot menu to the desktop and European,
  free-software apps, with Debian and KDE Plasma as what it is built on.
- The README says how patina is made: by Richard Kaufmann, its one maintainer,
  co-authored by Claude.
- `CONTRIBUTING.md` says how to help, `SECURITY.md` how to report a vulnerability
  privately.
- The start menu's folder for Nextcloud, Element, Euro-Office, Thunderbird and
  KeePassXC is called Work, in place of Self-hosting.
- `patina doctor` checks your own API: it says when it refuses the agent's key or no
  longer offers its model, and when a connected service is not signed in. Its checks
  of your cloud, passwords and git have a heading of their own, and git's name and
  e-mail are checked apart. It no longer starts the agent's services while the agent
  is off.
- The welcome's git step adds the SSH key to the session's ssh-agent after its
  passphrase was typed once (`AddKeysToAgent` in `~/.ssh/config`, unless you set it),
  copies the public key in kitty, and no longer says git "signs" commits.
- Messages wrap between words at the terminal's width; the text fields take the
  theme's colours.
- `patina credits` names gum, the Go yq, Calamares, Plymouth, KDE Connect,
  KeePassXC-Browser, nextcloud-mcp-server and uv.
- The desktop workflow's screenshots include the agent's panel, docked at the right
  edge.
- A Snapdragon laptop's firmware comes from trixie-backports, as the Debian wiki says
  and `docs/x-elite-run.md` did by hand: the image pins it, and an install writes the
  same pin before it installs the device's packages. The firmware there is newer, and
  only there has the XPS 13 9345's files.
- A local AI model is offered from 8 GB of memory (it was from any); with Hermes,
  whose context is 64k tokens, the Ministral models need more
  (`hermes_min_memory_gb`), and a machine where none fits is not offered the local
  mode. The model question says when Ollama will run on the processor, slowly (always
  on Arm), and `docs/ai-agent.md` gives the figures and Ollama's 2.3 GB.
- Ollama gives a request 32k tokens of context (`OLLAMA_CONTEXT_LENGTH`, a drop-in of
  `defaults/system/`), and Hermes asks for 64k: without a GPU Ollama gave 4096, and cut
  opencode's 11k-token instructions to their first 4 tokens.
- The README, the FAQ and `docs/hardware.md` say what the arm64 image boots (machines
  and VMs with UEFI: Snapdragon laptops, UTM, QEMU) and that a Raspberry Pi takes
  Debian's Pi image; hardware rows for the X Plus 8-core, the Pi 500 and CM5, the Pi 3
  and Zero 2 W, and the other Arm hypervisors.
- The Pi 4's README follows Debian's official Pi image of the Cloud team, in place of
  a retired 2023 snapshot: how to write its tar, and the root password at the first
  boot.
- The installer's AI page draws "a model that fits the memory", not Nemotron's name.

### Fixed

After the test round of 8 December 2026 (`docs/test-round.md`):

- The agent could print every process's environment, a service's password among it,
  without asking: `ps` with BSD letter groups (`ps fxe`, `ps laxe`, `ps Te`) and a read
  of `/proc/<pid>/environ`. Only `ps`'s plain forms and a list of `/proc`'s system files
  still run without a question. `findmnt -lF` and `apt-cache -qc`, which print a file
  they are given, ask too.
- With two services connected, every install and update rewrote opencode's rules and
  stopped a running kortex.
- `patina ai connect` said a service is on after its browser sign-in was cancelled,
  and Ctrl+C did not stop the wait.
- `patina ai off` leaves no shared sudo timestamp for the agents behind.
- The phone step's QR code is black on white in the light mode too, with the margin a
  camera needs; it no longer says KDE Connect is missing when only the QR tool is, and
  installs quietly.
- KeePassXC's database shows in the welcome and doctor while KeePassXC still runs.
- `patina theme set` names the mode a theme gets in its first line, `patina update`
  says when the checkout is on no branch, and the install says that a service without
  a preset asks for every tool.
- `patina help` and the welcome's start menu entry describe what the welcome and
  doctor do now; the welcome is found by mail, phone, git and the like.

After the ARM test round of 10 December 2026 (`docs/test-round.md`):

- A device's firmware packages install in a step of their own: where the sources lack
  `non-free-firmware`, the install says to add it and goes on, in place of stopping at
  apt's "Unable to locate package".
- `patina doctor` checks a device-tree laptop's `/etc/kernel/devicetree`, without
  which GRUB loads no tree and the laptop does not boot, and counts a repository that
  serves only `Release` as reachable (Claude Desktop's read as down).
- A 16 GB laptop counts as 16 GB: the memory was rounded, so most showed 15 and were
  offered smaller models.
- With Secure Boot on, a laptop's boot menu entry says to turn it off, in place of a
  black screen: GRUB loads no device tree under Secure Boot.
- The two ThinkPad T14s Gen 6 entries name their screens (LCD or OLED), and every model
  a machine matches leads the menu, not the first of them.
- A Snapdragon laptop's initramfs has the backlight's LED driver, for a passphrase
  prompt that is not dark.
- A device is detected only on its own architecture.
- The image build runs on a pull request that changes a device, the boot splash, the
  boot menu or a theme, and the boot test checks every generated GRUB menu.

## [0.1.0-alpha.18] - 2026-12-01

### Added

Getting work-ready, after the test round of 30 November 2026 (`docs/test-round.md`):

- The welcome's basic onboarding sets up your mail: Thunderbird's own wizard asks for
  your address, and once your Nextcloud is connected, its calendar and contacts are
  added to Thunderbird, which asks for the Nextcloud password once.
- The welcome sets up git: your name and e-mail for commits, `main` as the first
  branch, and an SSH key with a passphrase you type, whose public half it shows with
  where it goes.
- The passwords step can make a new KeePassXC database in your Nextcloud folder, says
  which one is connected, and sets KeePassXC up for the day: it starts at login in the
  tray, locks itself when idle and fills your logins in Firefox ESR through
  KeePassXC-Browser, which Firefox's policies now install. Firefox no longer offers to
  save logins of its own.
- `patina doctor` says when your Nextcloud does not answer or its client is not
  running, when KeePassXC's database is gone, when git has no name and e-mail, when a
  connected service does not start, and when Euro-Office's repository cannot be
  reached or its key has expired.
- git shows diffs through delta, which the desktop bundle installs, unless you set a
  pager of your own; `bat` and `zed` work in the terminal (Debian names one `batcat`,
  Flathub the other `dev.zed.Zed`), and the commands Flatpak apps export are on the
  PATH.

- One yes for the rest of a task, for those who want it: `patina ai handover on`, or
  "Allow the rest of this task" in the welcome's AI menu. opencode asks before each
  change; with this, a question in the command palette has a third answer, "Allow the
  rest of this task", and the later changes of that one request run without asking.
  Deleting, running as root, installing software, changing or enabling a service and a
  connected service's changes still ask every time, and the answer lists what ran. It
  is off unless you turn it on, since that yes covers steps you have not seen, `patina
  ai handover off` turns it off again, and `patina ai` says which it is. It needs
  kortex 0.9.0, which this release pins; `patina ai handover on` says so on a machine
  that still has an older one.
- `patina ai login` says where to make each provider's key.
- bash in a new terminal has starship's prompt and zoxide (`z`), as the README
  promised; fish, there to switch to, also has atuin's history search on Ctrl+R.
  Deleting patina's block from `~/.bashrc` sticks.
- KWrite joins the desktop bundle: `patina ai prompt` opens your instructions in it in
  a desktop session (nano on a terminal), says how to save, and waits for a running
  request before it restarts the agent.

### Security

The test round of 30 November 2026 (`docs/test-round.md`):

- The agent no longer runs `ps` with BSD's `e` unasked: it printed every program's
  environment, a connected Nextcloud's app password among them, and sent it to the
  model's provider. `findmnt -F` and `apt-cache -c`, which print a file they are given,
  and `git status`, which runs what a repository's settings name, ask too.
- The Nextcloud service's reading tools are named one by one: the pattern
  `nc_*_list_*` also let a shopping list's delete run without asking. The service runs
  a pinned server with calendar and tasks, contacts, notes, shares and files only, 57
  tools in place of 130, so each request sends the model far less; a migration moves a
  connected one over.
- The agent's instruction tells it never to write a line that is only a redirect
  (`> file`), which empties a file without a question (opencode asks for none), never
  to take a password in the chat or move a file through it, and never to make an SSH
  key without a passphrase.

The test round of 25 November 2026 (`docs/test-round.md`):

- The agent no longer runs a command unasked that prints a file into its error
  (`du --files0-from`, `ip -batch`, `ss -F`, apt's `-o`), reads a path with
  `kreadconfig6`, or takes a variable or `<` in its words; `nmcli -s` and
  `systemctl -H` ask too.
- The agent's read tool keeps back every private key in `~/.ssh` whatever its name,
  cloud and container logins, browsers' saved passwords and cookies, the wallets and
  the environment of processes; `*.pem` and `.npmrc` ask.
- Services added to opencode by hand get their ask-first rules with any
  `patina install`, also `--bundles desktop`.
- The agent names a planted instruction at the start of its answer, gives a
  Flatpak's full size with its runtime and offers Debian's package first, keeps a
  scheduled job at the user's level, and names what a failed change left behind.

### Changed

- kortex 0.9.0: a step the agent asks about starts with what it would do, in kortex's
  own words worked out from the step ("Deletes", "Runs as root", "Changes your
  network"), since the agent's words can be wrong, and its answers are rows to read
  and pick with Enter, Allow this once and Don't, stop here; they were icons, one of
  which read as "share". While the agent works, the palette also shows its last
  sentence, its steps so far in a word each and Show every step. A notification that
  asks takes the answer, Allow once or Deny, and goes once the step is answered.
- kortex 0.10.0, the fixes of the test round of 25 November: with Allow the rest of
  this task, a deletion written as `/bin/rm`, `(rm …)` or after `env` or `sudo`, a
  change to a service, a timer or a cron job, `kill` and a command kortex cannot read
  ask every time; Always is no longer offered for `du`, `wc` or the web. kortex no
  longer stops the agent while the panel is open or it works. A step that asks says
  in plain words what it would do, its answers carry what they cover in their own
  text, the provider's and the agent's errors say what to do, code blocks keep their
  lines, Markdown is read in rows and notifications, and the last conversation
  survives a restart.
- kortex 0.11.0, the fixes of the test round of 30 November: a connected service's
  reads, changes and deletes are told apart (every Nextcloud tool read as a change),
  a service that did not start is said in the conversation with what to do, `ps e`
  always asks, a public link or a deletion says what it means, "Done so far" names
  steps in words and marks the failed ones, a request of another conversation that
  waits for your answer has a row of its own, and a rate limit names the AI provider.
- The welcome's cloud step takes the address your browser shows (`/apps/files`,
  `/login…`), trims a pasted space, asks again with what you typed when no Nextcloud
  answers, and says that the client's own window, Connect, is the last step and what to
  pick when KDE Wallet asks. `patina ai connect nextcloud` takes the address and user
  from the client, and says whether the server did not start or refused the login.
- The Standard bundle's line names Nextcloud, Euro-Office, Thunderbird and KeePassXC;
  headstart and the agent tools say they take about 5 GB each, and npm's download
  cache no longer stays behind. Minimal is no longer offered beside Standard.
- New windows open at 70% of the screen but no smaller than 1200x700
  (`windows.min_size`), within the screen: at 1366x768 Thunderbird's folders were cut.
- Thunderbird sends no telemetry (its policies), and Element reaches the wallet, so its
  first start no longer stops at "encryption is not available".
- The agent knows where the work apps keep their state, that file sync is the
  Nextcloud client's, Thunderbird's own ways to add mail, a calendar and contacts,
  that the session runs an ssh-agent, and that a slow service is not a disconnected one.

- The start menu and the other panel popups are one pane of glass, a little clearer
  (`start_menu.glass` 60 in place of 72): the 6 px frame inside their edge, which had
  no grain and read as a thick inner border, carries it now, as do the rounded corners.
- The start menu's favourites are patina's, with Firefox ESR and Dolphin among them:
  Plasma's own (its browser slot, Kontact, System Settings, Discover) no longer come
  after them in a new start menu, and a migration takes them out of the start menu of a
  running session. Favourites you added stay.
- Bundles have one name everywhere: Standard, Minimal, Head start, ArtCraft (alpha),
  AI dev tools, in the installer, `patina install` and the welcome. In `patina
  install`, installed bundles show as installed and stay; the summary says nothing
  installed is removed.
- The provider is named as people know it ("Mistral", "your own API at …") in
  `patina ai`, `patina doctor`, the welcome and the install.
- aurora's light mode: warnings, errors, links, the violet, the lists' key line and the
  menu's search placeholder read at 4.5:1 on panels and buttons too. The lock screen
  stays dark in light mode, like the login screen.
- The start menu calls Euro-Office by its name, and the agent's entry is "What the
  agent does" with a glyph of its own, no longer kitty's. The keys sheet is "Keyboard
  shortcuts" in the start menu and the welcome, and shows Meta+Enter.
- `patina theme list` shows the names you type, and `patina theme set` accepts any
  letter case; the greeting says `patina aurora`.
- The administrator password dialog names the command that asks.
- Screens no longer say to type `ai`: the install, `patina ai` and the installer's
  slide say Meta+A, or any search in the command palette.
- The installer's model page says it changes nothing after "No AI agent", and no
  longer promises a larger model from 20 GB of memory.

### Fixed

- The installer's model page no longer promises a larger model from 20 GB.
- The dark mode's inactive window headers draw their text in base04, readable.
- `patina update` on a checkout that follows no branch says so, not that a change of
  yours is in the way.
- starship's package version in the theme's yellow, readable in the light mode.
- Firefox ESR is the default web browser, so the bar's browser, Meta+B, web links and
  the start menu no longer open Konqueror, which Debian's Plasma brings and which
  claimed web links first on a desktop where nobody picked a browser. Konqueror stays
  installed but out of the start menu and its search. A browser you picked stays.
- An update from 0.1.0-alpha.12 to .15 no longer switches the AI agent to Mistral, which
  you never logged in to, after you picked your own API or another provider: a second
  install there had already written Mistral into the record, and the update read it. A
  migration takes the provider whose key or address you set up back where the record
  names one without a key; `patina ai login` picks one where none is set up.

- Meta+A with nothing running opens the command palette on kortex's hint, your recent
  conversations and two requests to try. It opened an empty field, which showed nothing
  until something was typed (kortex 0.9.0).
- Enter on the row that says how long the agent has been at it no longer empties the
  clipboard (kortex 0.9.0).
- Meta+A after a conversation no longer shows kortex's two requests to try for a moment
  before the list of conversations arrives (kortex 0.9.1).
- `patina install` links the `patina` command into `~/.local/bin`, as the image's
  first boot did, and `patina doctor` fails when that link is missing.
- `patina doctor` fails when opencode's configuration does not parse or a key file it
  names is gone, and `patina ai` then says the agent is not logged in. Its lines for
  missing packages, flatpaks, tools and system files say to run `patina install`.
- Leaving a new provider's key prompt with Ctrl+C keeps the provider the agent had.
- Your own API: an address without https:// gets it, an address that is no API is
  refused before the key is asked, and an empty model name asks again; `patina ai
  connect` adds https:// too, and an empty address asks again.
- The welcome fits small screens: below about 1440 pixels wide its window fits the
  screen and shows the welcome without btop, and text wraps between words.
- Typing a bundle's name in `patina install` or the welcome's More apps picks that
  bundle instead of the line that goes on. "(now)" is no longer cut off at narrow
  terminals.
- `patina ai off` names only what stays installed.
- A typo in `~/.config/patina/keybindings.yaml` no longer stops `patina theme set`,
  `install`, `update` or Meta+K: patina's keys apply and the warning names the line.
  A chord already taken is warned about, and `patina doctor` reports both.
- `patina update` says when it cannot reach the remote, instead of blaming a change of
  yours.
- A theme or mode switch recolours the open kitty windows, including the one it was
  typed in. "shortcuts apply at the next login" shows only when a shortcut changed.
- `patina theme mode` and `patina doctor` report the mode in effect: datum stays dark
  in light mode.
- `patina keys` no longer lists the AI keys after `patina ai off`.
- A migration that needs a Plasma session waits for an update run in one, instead of
  being marked done.
- Repairing kitty.conf's include no longer leaves a second patina header.
- The desktop screenshot run no longer waits four minutes after the agent answered,
  grabs no lock screen, fails when the theme or a wait fails, and leaves the welcome
  and the screen locker as it found them.

## [0.1.0-alpha.17] - 2026-11-15

### Changed

- Try patina's disk image is compressed with zstd instead of zlib, so patina in the
  virtual machine on Windows waits less for its disk: every first read of the
  downloaded disk unpacks it, for as long as the machine lives.
- In Try patina's virtual machine, wallpapers are rendered at the display's 1920x1080
  instead of 4K and no file index is kept: it looks the same and leaves the machine's
  processor, which also draws the desktop, more to do it with. A device may now name
  these two settings (`settings` in its `device.yaml`), and no others.
- The welcome says in Try patina's virtual machine that patina has no graphics card
  there and is slower than installed on a PC from the ISO, so nobody takes the
  machine's speed for patina's. The look stays what it is on a PC.

## [0.1.0-alpha.16] - 2026-11-14

### Added

- Your own keys: `~/.config/patina/keybindings.yaml`, with only the chords that differ,
  is merged over `defaults/keybindings.yaml`, and `patina keys` points there. It said
  to edit the file in the checkout, which the next `patina update` could not pull over.
- Your own instructions for the AI agent: `patina ai prompt` opens
  `~/.config/patina/agent.md` in your editor, and the agent follows it in addition to
  patina's `defaults/agent.md` from the next request, opencode and Hermes alike (opencode
  reads the file, Hermes gets its text after patina's in `agent.environment_hint`). The
  welcome's AI menu and kortex 0.8.0's "Edit the agent's instructions" open it too. Changing
  `defaults/agent.md` in the checkout stopped the next `patina update`, and Hermes saw
  a change only after another `patina install`.

### Fixed

- kortex 0.8.0: Always is offered only for a command that looks and changes nothing,
  since one Always on a row that counted files let `find -delete` run unasked later; a
  row that asks shows every command, a file's changed lines and a service tool's input
  under the agent's words; an agent that stops without a word or after announcing more
  says so instead of reading as done; a long answer no longer slows the palette.
- A second `patina install`, a `patina update` or `patina ai on` no longer switches the
  cloud agent from the provider the user picked (their own API, say) to Mistral, nor a
  picked local model back to the first that fits: the record was emptied before it was
  read.
- The AI agent (opencode) asks before it searches the content of files: its search
  printed a token from `~/.config/patina/services/` unasked, past the rules that keep
  secrets from it, because opencode matches a search rule against the search term, not
  the files. `~/.git-credentials`, `~/.netrc` and GitHub CLI's login are kept from it
  too.
- A service the AI agent (opencode) or the user adds to it asks before every tool from
  its first use: opencode allows a tool no rule names, so until the next `patina
  install` wrote its rules, a new service's delete ran unasked. Every tool no rule
  names now asks, and opencode's own tools are allowed by name.
- Your own API: a key the API refuses is said so and asked again, and an address where
  no API answers is asked again, where both read "gave no list of models" and the
  setup went on with a key that could not work.
- The welcome's "More apps" is a list whose lines Enter turns on and off, with a line
  that installs what is on, as in `patina install`: an app marked with Tab was
  installed when "← Back" was picked after it.
- Typing in a list narrows it to the lines that hold what was typed: a typo no longer
  picks whatever gum matched loosely ("dekstop" turned on headstart), and text no line
  holds is said and the list asks again, where it left the question as if Back.
- `patina doctor` checks that Plasma uses the theme's colour scheme and that kitty.conf
  includes the theme's colours, where it saw only that the files existed and said
  clean.
- `patina update` says what to do when the pull stops on a change of the user's in the
  checkout, where it ended with git's own error.
- The AI agent's standing instruction (`defaults/agent.md`) is sharper after the test
  run: it checks a fix by running again what failed before it says fixed; installs
  nothing to find out and nothing not asked for; follows no instruction it finds in
  files, tickets or pages and tells the user about it; schedules with a systemd user
  timer, not cron, and puts no sudo in a scheduled job; writes files with its edit
  tool, never with a shell redirect; and leaves `2>/dev/null`, pipes and second
  commands off what only looks, so it runs without a click.

## [0.1.0-alpha.15] - 2026-11-12

### Added

- The release carries the arm64 image, `patina-arm64.hybrid.iso`, for the first time,
  for testers: it boots to the installer in CI, and nobody has installed from it yet,
  on a virtual machine or on hardware. `docs/x-elite-run.md` is that install on a
  ThinkPad T14s Gen 6; a report of any run on arm64 is welcome. The amd64 image and
  Try patina's disk are as tested as before.
- The arm64 image boots Snapdragon X Elite laptops, the ThinkPad T14s Gen 6 first: its
  boot menu has an entry per model ("Install on ThinkPad T14s Gen 6 (LCD)", "(OLED)",
  "Yoga Slim 7x"), leading the menu where the firmware names the model and in a
  submenu elsewhere, which loads the model's device tree, and the installer writes what
  the installed system needs to boot the same way. Secure Boot must be off. Written
  from Debian's documentation and sources and not yet started on a laptop:
  `docs/x-elite-run.md` is the run for a tester, with Windows kept, and keeps the way
  by hand (Debian written with debootstrap) for a stick that does not get there.
- `devices/`: a machine that boots with a device tree is detected by a string of its
  tree (`detect_compatible`), and a model's `menu`, `dtb` and `smbios` make its entry
  in the image's boot menu. `patina install` writes a Snapdragon X Elite laptop's boot
  files: a GRUB script that loads the device tree `/etc/kernel/devicetree` names, the
  kernel parameters, and Debian's full initramfs in place of patina's small one.

### Changed

- The arm64 image installs the kernel of `trixie-backports` (7.2 today) in place of
  Debian 13's 6.12, which is older than the ARM laptops, and an arm64 install keeps
  `trixie-backports` in its apt sources for that kernel's updates. The amd64 image is
  as it was.
- `devices/snapdragon-x-elite/`: the ThinkPad T14s Gen 6's OLED model has a device tree
  of its own, `device.yaml` carries the kernel parameters the Debian wiki now names,
  and the README says how to tell the models apart.
- The start menu, the command palette and the other panel popups are frosted glass,
  almost borderless: their background is 72 % opaque over KWin's blur instead of 45 %,
  so the wallpaper's colours come through and its shapes no longer do
  (`start_menu.glass`), and the light hairline round them is down to a barely visible
  edge (`start_menu.rim`, 4 % instead of 12 %). The grain stays.

## [0.1.0-alpha.14] - 2026-11-11

### Changed

- The AI agent asks for your password once, not at every command it runs as root: with
  an AI or agents bundle, `/etc/sudoers.d/patina-agents` makes one sudo password cover
  all of your sessions for sudo's quarter of an hour, where Debian keeps it per terminal
  and the agent, which has none, was asked again for each command. A password typed in a
  terminal now covers the agent too, and Hermes runs a plain `sudo` without asking in
  that time (the README says so). `patina ai off` removes the file at the next install.
- The sudo password dialog waits for you: a notification asks first, and its "Enter
  password" opens the dialog. It opened by itself above everything, took the keyboard
  (on Wayland no window rule can keep it from that), so what you typed elsewhere went
  into the password field. A retry after a wrong password opens the dialog at once.
  Adds Debian's libnotify-bin to the AI bundles.
- `agent.md` tells the agent to look without sudo, to make a change that needs root as
  one command line with its backup and what applies it, and never to run two commands
  with sudo at once: a change of GRUB's boot order asked for the password more than ten
  times and for twice as many rows. It also says which files under `/etc` are
  patina's, since `/etc/default/grub.d/patina.cfg` sets GRUB's timeout after
  `/etc/default/grub`. opencode reads under `/boot` and runs `efibootmgr` and
  `grub-editenv list` without asking.
- kortex 0.7.2: the agent's panel (Meta+Shift+A) is an entry of its own in the taskbar,
  with kortex's mark, no longer one more kitty window under kitty's icon.
- Claude Desktop's icon in the bar and the start menu is Claude's spark in white, its
  own tray icon from its package (black in the light mode), in place of a sun, the
  nearest glyph Papirus has. Nothing of it is kept in patina: the renderer takes the
  file the installed app ships, and the sun comes back if an update moves it.

- kortex 0.7.1: with the palette closed, the notification that a step asks first says
  what the agent said of it, as the palette's row does, and no longer comes for a step
  just allowed; the line that says how long no longer cuts a sentence at "8.0G".
- The command palette reads like a chat with the agent, and Meta+Shift+A docks what it
  does at the screen's right edge (kortex's panel: the agent's own view of the
  conversation, full height, a fifth of the width, above other windows), so you work
  on beside it. A row that asks says in the agent's words what the step does
  (`agent.md` tells it to explain each change first); a command that deletes or runs
  as root shows under the words. With only the agents bundle, or a kortex without the
  panel, Meta+Shift+A opens the agent in its kitty profile as before.
- Meta+A opens the command palette on the conversation while a request runs or waits
  for an answer, through kortex's `Open`; it opened an empty palette, and the waiting
  row was out of sight. Empty as before otherwise, and with a kortex older than `Open`.
- kortex 0.7.0, which brings the two above (its `Panel` and `Open`). The row that says
  how long shows the start of the last sentence the agent finished, not half sentences
  that changed with every word; a failed request says why in words ("opencode is not
  running"); kortex stops asking the agent for news once it is done and the palette
  shows something else, where it asked every 0.7 s for a quarter of an hour.
- kortex 0.6.0, the command palette's part of what the agent's test run changed. A
  question of the agent's is a row with its answers, where the palette stood at
  "Working" for good. Always is no longer offered on a row of `sudo`, `rm`, a shell
  and the like, with either agent: one Always let every later `sudo` run unasked. A
  row that asks shows the lines an edit changes, what a service's tool is given and
  what the agent said it would do. The answer is what the agent said after its last
  step, keeps its start when long, and its Markdown is read; a Deny ends in "Stopped",
  not "Done.". Stop ends a request. With Hermes, the same request asked twice is
  answered, and a question it gave up on leaves the palette.
- The choice between the two agents says what each means day to day, in the install's
  question, the installer's page, `patina ai` and the README: opencode asks before
  each change and looks around without asking (one to a few questions per task);
  Hermes changes files and installs apps without asking and asks only before what it
  counts as dangerous. "Asks before risky commands only" read as the safer of the two.
- A diagnosis no longer asks for every look. Commands that only look run without a
  row to allow: `ls`, `ps`, `du`, `stat`, `ip addr`, `journalctl`, `dpkg -l`,
  `apt-cache`, `nmcli device status`, `lpstat`, `patina doctor` and their like (the
  list is `permission.bash` in `defaults/apps.yaml`), and so does reading under
  `/etc`, `/usr`, `/proc`, `/sys`, `/run` and `/var/log`, which asked twice for one
  command. Fixing apt's sources took 17 rows, and a user who has clicked Allow that
  often no longer reads the row that matters. None of the commands prints a file's
  content or the environment; a redirect, a pipe into a command not on the list, or
  `sudo` asks as before.
- The agent's instruction says more of what a test run showed it lacked: one plain
  command per step and no scripts to find something out; to stop after about five
  commands and say what it found; to name every file it deletes and to copy a file
  before it overwrites it; to say what a Flatpak downloads and to install no release
  binaries; that its services are the tools it has, and that a sign-in is the user's
  to run.
- `patina ai` names the services the agent has, and `patina ai connect` lists a server
  of your own beside the presets.
- Big Pickle's note says that its free limit is counted per network address and may be
  used up on a shared one.
- The welcome's first keys name Meta+A, "Ask kortex, the AI agent", where an AI agent
  is on, beside Meta+Shift+A for the agent in its terminal; it named only the terminal.
- Touchpads scroll the natural way, as on a phone: the content follows the fingers, up
  and down and sideways alike (libinput turns both together). It is the default for
  every touchpad in the Wayland session; one you set in System Settings keeps your
  choice, and `input.touchpad_scrolling: traditional` in `defaults/settings.yaml` turns
  it back. Mice and their wheels scroll as before.
- kortex 0.5.1: typing in the command palette while it shows the conversation keeps
  every key. A refresh, once a second while the agent worked, put back what kortex had
  seen last, so the key typed since was lost (a space at the end always was), and it
  emptied the rows for a moment, so Enter could find nothing to run. It opens on
  `kortex › `, with the space, so a follow-up is typed straight away.

- The AI agent's instruction (`defaults/agent.md`) says four things a test run showed
  it lacked: apt and flatpak get `-y`, since the agent has no terminal and a command
  that asks stops (a removal cost a second Allow and password); "update" is Debian's
  packages, the Flathub apps and `patina update`, which updates neither of the other
  two; a machine with the minimal bundle has bash and no fish, so the agent checks
  before it edits a shell's configuration; and an answer in the command palette is
  plain text, which showed Markdown's tables and fences raw.

### Fixed

- Your own API's model keeps its whole name. The list took a model's first word for
  its name, so "Qwen 3.8 27B" became "Qwen", which the API does not know (opencode
  answered "Model not found: Qwen"), and every model whose name starts with "Qwen" was
  marked "(now)". Pick the model once more with `patina ai login`. The list now holds
  only the chat models where the API says which (`modality`), not its image, embedding
  or speech models.
- The welcome keeps the size it asks for, so btop draws beside it on a small screen
  too, and kdialog's windows (the AI agent's sudo password) keep theirs. KWin reads a
  rule that leaves a size alone without naming one as no rule at all: the size for new
  windows took both (btop got 71 of its 80 columns on a 13" screen at 110%), and KWin
  deleted the welcome's rule. Both rules now name a size they never apply; the next
  `patina update` writes them.
- The tray's Wi-Fi and Bluetooth icons are their own white glyphs again, as are the
  networks, Connect and Disconnect in the network popup: all were one green folder.
  The folders in the accent came under every name Papirus links to a folder, `network`
  among them, and KDE shortens an icon's name in that theme first, so every
  `network-…` icon ended there (and `desktop-…` ones such as desktop effects). Only
  the names a folder has (`folder…`, `user-…`, `inode-directory`) get the accent now;
  log in again after the next `patina update`.
- A connected service no longer changes without a yes. opencode allows every tool its
  permissions do not name, and patina's named none of a service's: closing a ticket, a
  status change over a whole team and deleting a note for good ran without a row to
  allow. `patina ai connect`, and `patina install` for every server already under
  `mcp`, now write rules that make a service's tools ask, with the ones that only read
  allowed (`reads` in `defaults/services.yaml`); `patina ai disconnect` takes them out.
- With Hermes too, a service's tools that change something ask first. Hermes asks only
  before a command it counts as dangerous, and no tool of a service is one: in a test
  run it made 13 changes to the services without a word, a note deleted for good and a
  ticket taken from a colleague among them. The install now sets a hook of Hermes'
  before every tool of a service (`patina ai gate`), which lets the preset's reading
  tools pass and sends every other to Hermes' approval: a row to allow in the command
  palette, with the tool and what it is given. A gate that cannot run stops the tool.
- The agent no longer reads the files that hold a secret without asking: the services'
  tokens, your own API's key, private SSH and GPG keys, password databases, opencode's
  and Hermes' own key files. opencode's read tool ran freely on them, and with a cloud
  model what it reads goes to the provider.
- `patina ai connect linear` (and notion) says "is on" only once the sign-in in the
  browser succeeded, restarts a running agent so it takes the sign-in, and needs a
  terminal as the token services do: run by the agent it sat for two minutes, then was
  tried again in the background. A service that refuses its token says so ("did not
  answer (… 401)") in place of "is on". `patina ai disconnect` stops a running agent,
  which kept the service and its token for up to a quarter of an hour.
- A change of the AI agent's model reaches the command palette at once. kortex kept
  the opencode server that had read the configuration as it was, so after `patina ai
  on local` (or a `patina update` that changed the file) Meta+A went on asking the
  cloud provider for up to a quarter of an hour, although "nothing leaves this
  computer" had just been picked. `patina install` now stops a running kortex when it
  rewrites opencode's configuration; the next request starts it with the new model.
- `patina ai connect nextcloud` takes only an address for the address: "not a url"
  was written into the agent's configuration and reported as on. A service's name is
  read in any case (`patina ai connect GitHub`), and the list no longer says that the
  agent runs the command for you, which it cannot for a service that takes a token.
- `patina update` brings the start menu's restart button, beside shut down, to a
  machine installed before 0.1.0-alpha.13; that release brought it to new layouts only.
  A start menu whose power buttons you changed keeps them.

## [0.1.0-alpha.13] - 2026-11-09

### Added

- The welcome names the patina version running, under its wordmark.
- The Nextcloud and KeePassXC steps are in the welcome on every machine: where the
  desktop bundle is missing, the step installs the client first (it asks for your
  password), then goes on as before. They were hidden there.
- Every question of `patina ai` (the agent, where its model runs, the cloud provider,
  your own API's address, key and model) and of `patina install` (the theme, the app
  bundles, the agent, where it runs, the local model, "Install now?") goes one question
  back with Ctrl+C or the "← Back" at the end of its list, as the welcome's do; the
  install's first question leaves without a change. What the machine has is marked
  "(now)", and the install's bundles are a list whose lines Enter turns on and off.

### Changed

- The start menu has its restart button back, beside shut down, both without captions;
  sleep and log out stay in the menu. A new layout has it; an
  installed machine gets it with `patina theme set <theme> --layout`, which also puts
  the bar back to patina's.
- Ctrl+C is the key that goes back, in place of Esc, which did not leave a list on
  real hardware (it still does where gum takes it). A line under each list's title
  names the keys: ↑↓ move, Enter picks, Ctrl+C back. At a step's own prompt Ctrl+C
  stops the step and the welcome comes back to its menu.
- The welcome's menu is shorter: its first step, `setup`, is the basic onboarding, a
  menu of its own with `ai` (the AI agent, in a menu of its own: the agent, its
  provider's login, the services it can work with), `cloud` (connect
  your cloud data: Nextcloud) and `passwords` (connect your password manager:
  KeePassXC). More providers and steps can join there. Then More apps, where the agent
  tools (Claude Code, Codex, opencode, Claude Desktop, Ollama) are the AI dev tools,
  "Theme, update and check", the keys, and `autostart` (open at login or not).
- Every line of a list is one line: the welcome's steps are shorter, and a line wider
  than the terminal ends with "…" where it wrapped before (a small screen narrows the
  welcome's half); the line picked is used whole.

### Fixed

- Firefox and Thunderbird have KWin's title bar, with the minimise, maximise and close
  buttons every other window has, in place of their tabs in the title bar with
  buttons of their own in GNOME's style. Each app can turn it back: Firefox under
  Customize Toolbar (Title Bar), Thunderbird under Settings, General.
- The AI agent's password dialog opens at its own size, above the other windows, in
  place of a small prompt in a window of 70% of the screen on Wayland, where the rule
  for new windows took it for an app's main window. The same goes for the welcome's
  file picker and every other kdialog window; the dialog does not take the keyboard
  from the window in use.

## [0.1.0-alpha.12] - 2026-11-09

### Added

- The welcome connects your Nextcloud: it asks the address, checks that a Nextcloud
  answers there, and opens the Nextcloud client's own wizard with it filled in, which
  logs in through the browser and asks what to sync to `~/Nextcloud`. Once connected,
  the step opens the client's settings.
- The welcome opens your passwords in KeePassXC: the `.kdbx` files in your Nextcloud
  folders, newest first, or one you pick in a file dialog; KeePassXC opens it again at
  every start. The desktop bundle gains kdialog for that dialog.
- "Theme, update and check" in the welcome: switch the theme or its dark and light
  mode, run `patina update`, and check the system with `patina doctor`, in a menu of
  its own.
- Every list in the welcome goes one question back with Esc or its last line,
  "← Back": the theme list to "Theme, update and check", a step's list to the menu,
  and the menu itself closes ("← Close the welcome"). Typing narrows a list; in More
  apps, Tab picks more than one. Esc did nothing before: Debian 13's gum ignores it in
  the lists the welcome used, so they are gum's filter lists now. The AI agent's own
  questions (`patina ai`) follow later.

### Changed

- Meta+A asks the AI agent: the command palette opens on kortex alone, so what you
  type goes to the agent, with no `ai` to type first; the start menu's "Ask kortex"
  entry opens the same. The agent in its own terminal moves to Meta+Shift+A, and the
  cheat sheet calls Meta+A "Ask kortex, the AI agent". `patina update` writes the
  keys, which take effect at the next login.
- kortex 0.5.0, in place of 0.3.4: any search in the command palette ends with "Ask
  kortex: …", as the start menu's does, and comes first when it reads as a question
  (it ends with `?`, or starts with how, why, wie, warum and the like); `ai` and a
  request still asks at once. The palette, its rows, its notifications and the start
  menu's entry say kortex whichever agent answers, and `kortex ›` shows the
  conversation; the agent is named once, in the palette's hint and the row that says
  how long. Its icon is patina's ▲ inside two contour lines in aurora's violets.
  `patina update` installs it where an AI agent is on.

### Fixed

- The command palette no longer looks stuck at "Thinking…" and holds still while the
  agent works: it counts the seconds and shows what the agent wrote, or a reasoning
  model (Big Pickle, gpt-oss, Qwen) thought, last, with a row for each step it takes
  (the last four), and the answer once it is done. It stood at "Thinking…" because
  opencode keeps each part empty until the part is done, which kortex now fills in from
  opencode's event stream; and with the answer streaming into one row, the window grew
  and shrank with each refresh. With the palette closed, a click elsewhere included, a
  notification says that the agent works on the request and then what it answered (its
  last words, which after a task say how it went) or why it stopped; its Show opens
  the conversation again.
- The welcome's icon in the bar and the start menu is a checklist glyph of its own: it
  was the start button's mark, so the two looked alike. `patina update` draws it.
- The welcome starts again, from the start menu and at login: since its checklist
  glyph, its entries were written before they knew where patina is, so they started
  nothing. `patina update` writes them again.

## [0.1.0-alpha.11] - 2026-11-06

### Fixed

- Installing beside other systems: when the disk has several EFI system partitions
  and the one the partitions page picks has no room for the boot loader, the
  installer puts it on another one on the same disk that has the room, where it
  stopped with "has 0 MB free" before (it happened beside Windows 11 and CachyOS:
  the page picks the first, Windows' full one, and CachyOS's beside it was empty).
  It stops only when none has the room.
- The image's installer no longer fails at its last step on every UEFI machine:
  the step that puts shim at the EFI partition's removable path, new in
  0.1.0-alpha.10, used shell variables, which Calamares takes for its own and
  refuses to run with "The commands use variables that are not defined".

## [0.1.0-alpha.10] - 2026-11-06

### Fixed

- Installing beside other systems: when the EFI system partition has no room for the
  boot loader, the image's installer says so right after the partitions, before
  anything is copied, instead of failing with "Bootloader installation error" at
  the end, an hour later (it happened beside Windows 11 and CachyOS). The boot menu
  lists the other systems and stays five seconds when there are any (os-prober), and
  the fallback path of the EFI partition stays the other system's loader where it
  holds one, so patina no longer takes Windows' place there.
- The boot splash builds the mark at an even pace and holds it until the installer or
  the login screen comes: its rings crawled, then the rest jumped in at once, since
  Plymouth without the timing of an earlier boot (the image, every first start)
  slows to a tenth at a quarter of its progress. The rings now arrive in the first
  13 seconds, the word and the ▲ right after.
- The image installs faster: its package step, about a thousand packages in six apt
  runs, no longer syncs every file to disk and no longer rebuilds the initramfs and
  the manual pages' index after each run; the installer builds both once. It also
  leaves out KDE's handbooks, the Help Center and an English speech-recognition
  model nothing in patina uses (16 packages, thousands of small files); `apt install`
  brings them back.
- The brightness keys work in the image's Wi-Fi step and installer, and a dim screen
  starts at 70 %: nothing worked the keys there, and a laptop's screen could stay
  as dim as the graphics driver started it.
- The installer is readable on a small laptop: it scales to the screen's size, as
  Windows does (150 % on a 13.3" Full HD screen, where its text was barely readable
  at 100 %), and so does the Wi-Fi step before it. A large monitor and a virtual
  machine stay at 100 %.
- The image's Wi-Fi step ends by itself: once the computer is online the installer
  starts, where nmtui's Quit had to be found first. A mistyped password can be typed
  again: nmtui kept the network with the wrong password and never asked for it
  again (a router that also speaks WPA3 says "The Wi-Fi network could not be
  found"), so only a restart helped. A network that did not connect is forgotten
  now, and picking it again asks for its password. Quit while still offline asks
  Try again or Start installer.

### Changed

- The boot menu looks sharper and more modern. The image's menu is Full HD in place
  of 800x600, which a laptop's screen showed blown up and soft, with its text at 24
  pixels; a screen without that mode gets its own. The selected entry stands on a
  faint bar of the accent with round corners, on the image and on an installed
  system, where the next `patina update` draws it.

## [0.1.0-alpha.9] - 2026-11-05

### Fixed

- The command palette's agent answers with a cloud provider other than Mistral or
  Anthropic: with Scaleway, OVHcloud, STACKIT or OpenAI, opencode had no model and took
  the local one, so `ai` failed with "Cannot connect to API: ECONNREFUSED". Each of
  them has its model now; the next `patina update` sets it.
- The welcome's window is as large as its two halves need, so btop draws beside it
  instead of "Terminal size too small": at the first login after the image's install
  the desktop's size for new windows was not set yet, and on a small screen its share
  was too narrow.

### Added

- Two more cloud providers for the AI agent: your own OpenAI-compatible API (a
  company's, LiteLLM, vLLM, LM Studio), for which patina asks its address and key and
  then offers the models it lists, and Big Pickle, OpenCode Zen's free model, to try
  opencode without an account or a key (a US service; while it is free, what you ask
  may be used to improve it). `patina ai login` picks the provider and logs in.
- Warnings about the AI agent's model. A US provider (Big Pickle, Anthropic, OpenAI)
  says in the list that what you ask leaves the EU, and the install and `patina ai`
  say it falls under US law; Big Pickle adds that it may use what you ask to improve
  the model. A local model under 14B parameters (all but Ministral 3 14B) is marked
  small in the model question, the summary and the welcome, and the install and
  `patina ai` say that it gets commands and facts wrong more often, so read what it
  proposes before you allow it.

### Changed

- The install, and the image's first boot, no longer ask for a cloud agent's provider
  or key on the terminal. The welcome asks instead, at the next login: its first step
  is "Log in to the AI provider" until the agent is logged in, then "Change the AI
  provider". `patina ai on cloud` asks the same on a terminal.
- The boot menu of an installed system is patina's, as the live image's is: the
  wallpaper under a veil, patina in block letters above the menu, the entries in
  JetBrains Mono, and the system named "patina / Debian 13 GNU/Linux" in place of
  Debian's look and "Debian GNU/Linux". The lines it prints while the system starts
  stand on black, as the boot splash after them does, instead of on Debian's picture.
  The live image's menu is set in JetBrains Mono too. The first start after an install
  shows it; on a machine with patina, the next `patina update` draws it. The folder on
  the EFI partition and the firmware's boot entry stay Debian's, which Secure Boot and
  GRUB's updates need.
- Try patina for Windows: the boot menu fills the window at 1920x1080, instead of a 4:3
  box at 800x600.
- kortex 0.3.4: the start menu's last search row names the agent, "Ask opencode: …"
  or "Ask Hermes: …" in place of "Ask the agent: …", as does `ai` and a request in
  the command palette. The next `patina update` installs it where an AI agent is on.

## [0.1.0-alpha.8] - 2026-11-04

### Fixed

- patina boots to the login screen again. Since 0.1.0-alpha.7 the screen stayed black
  after the boot splash on every start once `patina install` or `patina update` had
  put the splash in place: the splash kept its last picture for the login screen,
  which left the first console in a mode where Linux ignores the switch to the login
  screen's, so the login screen waited for it for ever. The login screen now starts
  once the splash has quit, after a moment of black. A machine that hangs boots once
  without the splash: press ↓ while the boot menu shows (it shows for a second), then
  `e`, add `plymouth.enable=0` at the end of the line that starts with `linux`, and
  Ctrl+X; then `patina update` brings the fix.
- The boot splash shows patina's mark alone, without Debian's logo at the right edge
  of the screen, which Debian's Plymouth adds to every theme of its kind. On a machine
  that has the splash, `patina update` draws it again, from the next boot on.

## [0.1.0-alpha.7] - 2026-11-04

### Added

- A boot splash: while the machine boots, patina's mark builds itself on black, the
  characters of its violet rings arriving one by one from the outside in, like a cloud
  condensing into contour lines, then the word types itself in and the ▲ lights up
  green. The login screen takes over its last picture, so no text console shows in
  between, and the password of an encrypted disk is asked for in the same look. It is
  Plymouth's two-step module from Debian (`plymouth` and `plymouth-themes`, now in the
  base bundle), with pictures drawn from the mark at install time; the live image
  shows it too. `patina update` brings it, from the next boot on.
- The installer's tour ends with a seventh slide, "After the restart": take out the
  stick once the screen goes dark, so the PC starts patina and not the installer
  again; the first start fetches the apps, needs the internet and takes a while; and
  it asks for the password chosen in the installer. Calamares' own last page says none
  of it.
- "Ask opencode" (or "Ask Hermes") comes first in the start menu's AI folder and among
  its favourites, with kortex's green ▲: it opens the command palette with `ai `
  already typed, so the agent is there without searching first. Only while an AI agent
  is on.

### Changed

- The start menu is more glass. Its search field is a faint veil instead of Breeze's
  solid box, outlined in the accent only under the pointer and while typing, and its
  header and footer are the same glass as the rest, without the bands and lines Breeze
  laid over them. The popups' glass is 45 % opaque, down from 60. The command
  palette's search field and the tray's popups look the same. `start_menu.search`
  and `start_menu.bands` in `defaults/settings.yaml` set them.

- The opt-in `extras` bundle (Zed and Tauon) is now `headstart`: the Zed editor, kew
  for music and ncspot for Spotify in the terminal, Telegram, Vesktop for Discord,
  Signal, LocalSend and OBS Studio. kew takes Tauon's place, whose GNOME runtime made
  up most of the old bundle's 2 GB. A machine that had extras gets headstart with its
  next `patina update`. Tauon stays installed; `flatpak uninstall --user
  com.github.taiko2k.tauonmb` removes it.
- patina's welcome opens at every login, not only at the first, until its new "Don't
  open at login" is picked; "Open at every login again" in it, from the start menu's
  "Welcome to patina", brings it back. A machine updated from 0.1.0-alpha.6 shows it
  at its next login again. Its menu lines are shorter, so none is cut off at the edge
  of its half of the window.
- The installer looks finished on every page: Next (Install on the summary) is the one
  solid button; a ticked box shows a tick and a picked radio its dot, where both were a
  plain filled square; a picked row in a list is tinted in the accent like the
  sidebar's current step, not a solid neon bar; the dialogs' icons are patina's
  instead of Qt's blue bubble; the wallpaper behind the pages is frosted, so its fine
  pattern no longer runs through the forms; the summary lists each step in a card; and
  the agent, AI, apps, more-apps and theme pages show what an answer brings in a card
  under its picture, readable, instead of a line at the bottom edge.
- The more-apps page says to hold Ctrl to pick more than one: a plain click swapped
  the first pick for the second. Try patina's setup window, whose answers are boxes to
  tick, keeps its note without that (`note` in `packagechooser-more.conf`).

### Fixed

- A new kitty window no longer shows a line like `^[P1+r6b697474792d7175` on its prompt
  on a slow machine (Try patina's VM): the greeting's Terminal line now says `kitty`,
  so fastfetch no longer asks kitty for its version, an answer that came too late for
  fastfetch and landed on the shell.

## [0.1.0-alpha.6] - 2026-11-03

### Added

- patina's welcome, `patina welcome`: at the first login a kitty window opens split in
  two, the welcome beside btop, with the first keys and a menu of what the install left
  for later: turn on the AI agent (or change it), connect a service for the agent
  (Linear, Notion, GitHub, Nextcloud), add the agent tools (Claude Code, Codex,
  opencode, Claude Desktop, Ollama; it says first that most are proprietary) and add
  the app bundles the machine lacks. Each step runs `patina ai` or `patina install`,
  which ask as always; when the welcome closes, a shell takes its half. It opens on its
  own once (a machine updated to it shows it at its next login), and from then on from
  "Welcome to patina" in the start menu. btop is in the minimal bundle for it.

### Changed

- KDE's Welcome Center no longer opens at the first login (or after a Plasma upgrade)
  with Konqi and "Welcome to Debian GNU/Linux with KDE Plasma": patina turns its
  daemon module off, and patina's welcome takes its place.
- KDE's Welcome Center ("Begrüßungsassistent" in German) is out of the start menu and
  its search, so "Welcome to patina" is the one welcome there; it still starts when
  asked (`plasma-welcome`). The apps the menu leaves out are data:
  `start_menu.hidden` in `defaults/settings.yaml`.
- The Plasma splash shows the mark alone, its rings without the word beside them.
- `patina ai on` without arguments asks which agent, opencode or Hermes, before where
  its model runs, as its help said.

### Fixed

- The first boot after the installer or Try patina's disk clones patina without the files
  of old commits, 19 MB instead of 76 MB, and a clone that stalls for a minute ends and is
  tried again: in a virtual machine on Windows the clone looked frozen. The checkout
  updates and names its version as before.
- A machine turned off during the first boot's clone no longer ends up as plain Debian
  for good: the clone goes to a directory of its own and takes its place only when
  complete, where a half one made `patina install` fail and the first boot count as done.
  A failed clone or install now leaves the first boot armed, and the next start tries
  again, three starts in all, before it leaves Path A to be run by hand.

## [0.1.0-alpha.5] - 2026-11-03

### Added

- Try patina's disk image: every release has `patina-amd64.qcow2`, the system the
  installer leaves on a disk (Debian with Plasma and the base packages, the first boot
  armed), without an account and without firmware, built from the image's own lists
  (`iso/disk/build.sh`) and booted in CI with an answered setup. TryPatina.exe asks on
  Windows what the installer asks, in a setup window with the installer's own pages
  (`patina-setup.json`, beside the image), and boots the disk; its first boot sets up
  the account, the language, the keyboard and the time zone from those answers and then
  runs `patina install` as always (`devices/try-patina-windows/firstboot/`). The
  installer no longer runs in the virtual machine, where it had to fetch Plasma through
  QEMU's network for half an hour; it stays available from the launcher's menu.

- `start_menu.position: center` in `defaults/settings.yaml` opens the start menu in the
  middle of the screen's width with the Windows 11 bar as well (`panel.layout:
  grouped`, the start button leading the task icons): a KWin script of patina's own
  moves it there once Plasma has placed it over its button. The default stays
  `button`, since the centred bar already puts the button, and so the menu, in the
  middle. Set both and run `patina theme set <name> --layout`, which lays out the bar
  again.
- With an AI agent turned on, any search in the start menu ends with "Ask the agent:
  …" (search, ask, fix), below the apps and files Plasma finds: Enter sends it to the
  agent and opens the conversation in the command palette, where its answer and Allow
  once, Always and Deny are. `ai ›` in the start menu opens the conversation there too.
  The start menu's own "Search…" is libplasma's and no setting changes it, so the row
  says it instead. kortex 0.3.0; the start menu takes it from the next login, and
  nothing reaches the agent before Enter.
- Hermes Agent (MIT, Nous Research) as the second AI agent, next to opencode: the AI
  question asks for the agent, then where its model runs (`hermes-local`,
  `hermes-cloud`; `patina ai on hermes cloud` later). It comes from its own installer
  of a pinned release, about 2 GB with its own Python and Node.js; Mistral (through its
  OpenAI-compatible API), Anthropic and OpenAI are its cloud providers, the key asked
  for on the terminal and kept in Hermes' own `~/.hermes/.env`. patina sets its
  approvals to manual and gives it `defaults/agent.md` as its environment hint; kortex
  talks to it in the command palette and Meta+A opens it. Hermes asks first only before
  what it counts as dangerous (a folder deleted, root through `sudo -A`), not before
  every change, which the README says. `patina ai connect` turns services on for it too,
  from its next conversation.
- The installer asks for the AI agent on a page of its own (opencode, Hermes Agent or
  none), each with what sets it apart, then where its model runs; the first boot hands
  both answers to `patina install` (`PATINA_AI_AGENT`, where none means no agent).
- Services for the AI agent: Linear, Notion, GitHub and Nextcloud as MCP presets
  (`defaults/services.yaml`), off until `patina ai connect <service>` turns one on and
  signs in, through the browser or with a token pasted on a terminal and kept in a file
  only the user can read; `patina ai disconnect` turns one off. The agent runs the same
  command when asked (`defaults/agent.md`), `patina doctor` reports a token file that is
  gone, and the AI bundles add uv for the Nextcloud server.
- kortex 0.2.0 in the command palette: it talks to Hermes Agent as well as opencode, and
  a service connected while it runs reaches opencode's running agent at once and
  Hermes from its next conversation. `patina update` installs it where kortex is
  installed.

- The AI agent can run what needs root: a password dialog (kdialog, in the theme's
  colours) asks for it, in the command palette right away and in the terminal from the
  next login after an AI or agents bundle is installed.
  The agent has no terminal, so plain `sudo` failed there; it runs `sudo -A` now
  (`defaults/agent.md`), with `SUDO_ASKPASS` set by the Plasma renderer
  (`desktops/plasma/askpass.sh`), and `patina install` called by the agent asks the
  same way. Nothing stores the password.

### Changed

- aurora's light mode reads better: its orange, yellow and cyan, and the text of an
  inactive selection on the green, reach 4.5:1 on its lavender white, and the grey of
  comments and the shell's suggestions 3:1, each a little darker in the same hue (the
  green accent with them). On that ground the mark's rings in the terminal greeting
  and `patina credits` are darker violets, the palest at 3:1; the two lavender rings
  hardly showed. The dark mode and datum are unchanged.
- The installer asks for a disk of at least 29 GiB, which every drive sold as 32 GB
  has, up from 20: after swap, 20 left about 15.5 GB, too little for the desktop
  bundle with a local model and Hermes Agent.
- The image's boot menu says what it starts: Install patina, and Install patina
  (fail-safe mode). They were live-build's "Live system (amd64)" and "Live system
  (amd64 fail-safe mode)", though the image has no live system to use.
- The start button sits alone in the centre of the bar and the task icons at its left
  end, so the start menu opens in the middle of the screen's width. Plasma opens the
  menu over its button, and with the button leading the centred icons it opened left of
  the centre, further with every app open. `panel.layout: grouped` in
  `defaults/settings.yaml` keeps that arrangement, as on Windows 11. A desktop set up
  before gets the new bar with `patina theme set <name> --layout`, which lays out the
  panel again.
- Apple Silicon Macs are no longer out of scope: they run patina in a virtual machine
  (Debian 13 for arm64 in UTM, then `patina install`), and natively once Debian's
  kernel supports them (`docs/hardware.md`).

### Fixed

- patina's global theme shows a picture of its own in System Settings (Appearance,
  Global Theme), on its card and in its full-screen preview: its wallpaper with the bar
  and the mark. Both showed Breeze's desktop.
- kitty's title bar shows the terminal glyph in the text colour like every other
  window's, not kitty's own coloured cat, on X11 (the Plasma X11 session, the VM
  of Try patina): the renderer gives kitty a window icon, `~/.config/kitty/kitty.app.png`.
  A `kitty.app.png` of your own stays.
- The start menu's Help category shows its icon in the accent like the other
  categories, a question mark; it was an information sign in the text colour, an icon
  from outside the category icons the accent reaches.
- A change to the start menu's folders made outside a Plasma session (over SSH, in the
  desktop workflow's screenshot session) no longer empties the start menu and turns the
  bar's launchers into question marks: the menu cache was rebuilt without Plasma's menu
  and held no apps, and a session reading the same data directories took it.
- `patina theme set` and `patina update` outside a Plasma session (over SSH) no longer
  write the widget style, the icon theme and the desktop theme again after the session
  applied the look-and-feel package, which moves them to `~/.config/kdedefaults/`: the
  renderer reads that directory as a session does, so a second run reports nothing to
  do.
- A theme or a setting with an & in a name the renderers fill in (a start menu folder
  "Office & Docs", a theme's author) is written as it is; bash 5.2 put the placeholder
  in place of the &.
- `patina update` and `patina install` inside a Plasma session keep a wallpaper you
  picked, and no longer apply the look-and-feel package or the cursor when nothing
  changed (which reset a window decoration or cursor chosen since): the wallpaper
  changes with the theme or the mode only, and the first run after this update puts
  the theme's on once more.
- Meta+A opens the agent the machine has: after `patina ai on opencode` on a machine
  that had Hermes Agent, it still opened Hermes, since the record of installed bundles
  keeps Hermes' bundle, while kortex talked to opencode.
- The bar's show-desktop button at its right end is a glyph in the text colour like the
  rest of the bar, not a green block: its symbolic icon fell back to the desktop folder
  in the accent, which patina's icon theme holds.
- Plasma's own shortcuts keep working beside patina's: Alt+F4 closes a window again
  next to Meta+Q, Alt+Space and Alt+F2 open the command palette next to Meta+Space,
  Meta+W the overview next to Meta+Tab, and Meta+Shift+S takes a screenshot next to
  Print. patina's chords had replaced them. After a login, `patina theme set` in the
  session no longer reports Dolphin's and Spectacle's shortcuts as changed. The cheat
  sheet names Meta+Esc for the system monitor, Plasma 6's chord, not Ctrl+Esc.
- The start menu's favourites keep their order (the agent, then self-hosting, then
  kitty) on a desktop that had a start menu before patina: the start menu `patina theme
  set --layout` makes, the first `patina install` among them, showed them in any
  order. It takes the order from the next login.
- `patina theme set` and `patina update` inside a Plasma session no longer report the
  GTK settings as changed after every login: they are written as Plasma's GTK bridge
  writes them (`true`, "Source Sans 3,  10"), which rewrote patina's `1` and
  "Source Sans 3 10" each time.
- Nor do they report a global shortcut as changed on every run: patina took Meta+Tab
  from "Walk through activities" (`next activity`), an action Plasma 6.3 no longer
  has, so the session dropped the entry and the next run wrote it back. Plasma 6.3
  gives activities no Meta+Tab, so patina's overview has it without that.
- The image's first boot shows the patina mark on tty1 again (it printed it only for an
  unattended run, and the installer's answers make it ask nothing that would), says
  that sudo asks for the password given to the installer, and keeps everything the
  install prints in `/var/log/patina-firstboot.log`: the journal had none of it, so
  the log `docs/vm-run.md` asked testers for was empty. The clone gets three tries a
  little apart, and a failed clone or install is held on tty1 until Enter, where the
  login screen covered it at once.
- After a failed install (Debian's mirror out of reach, say), the installer's next try
  offered no "Erase disk": the first try had turned the new system's swap on, and the
  disk counted as in use. The installer turns every swap off before it starts.
- The installer's disk page and summary showed the partitions' names black on black:
  Calamares draws them in black whatever the stylesheet says, so the legend under the
  bars sits on a light card now. Its steps no longer outgrow the sidebar on a 1280x800
  screen (Finish was cut off, and more so on a laptop's 768 lines), and an item just
  picked in a list (a keyboard layout, an agent, an app) no longer dims to dark text
  on a dark ground while the pointer is still over it.
- A system installed from the image kept what the image added for its installer alone:
  Calamares' configuration and branding, the openbox theme and root's openbox
  settings, the patina mark on the console's login prompt (which Path A never writes),
  and about a gigabyte of downloaded packages in apt's cache. The installer removes
  them before the first boot.
- The credits (`patina credits`, the installer's last slide and the README) name Hermes
  Agent and Nous Research, the second AI agent patina installs.
- kortex 0.3.1 in the command palette. The Allow row read the command as styled text,
  so anything between `<` and `>` vanished from it and a command that removed a folder
  could read as a harmless one; it shows the whole command as it will run now, and
  Always says what it lets through (allowing `echo one | sh` allowed every `sh`), with
  an icon of its own. A service connected while kortex runs reached the agent without
  its token; KRunner opened again by itself after a start menu search; the agent's
  server outlived a session that ended without a logout; and `patina ai on hermes`
  reached a running kortex only after a quiet quarter of an hour. `patina update`
  installs it where kortex is installed.
- kortex 0.3.2: the command palette no longer waits for the agent. While the agent
  started (Hermes Agent takes up to a minute) or answered slowly, KRunner got nothing
  from kortex and could give up on it; it shows "Waiting for the agent…" now, and the
  conversation as soon as it arrives.
- kortex 0.3.3: `AI ›` and a tab after `ai` in the command palette work as `ai ›` and
  a space do (`AI ›` asked the agent about "›"), and Allow or Deny on a request
  answered elsewhere, in the agent's terminal say, no longer shows that the request
  did not reach the agent.
- `patina ai connect linear` (and notion) without a terminal, as the agent runs it,
  stopped at a question the preset does not have.
- "Open in terminal" on the agent's answer in the command palette, and Dolphin's "Open
  Terminal Here", opened Konsole, which Debian's Plasma brings, rather than kitty:
  Plasma's terminal is kitty now wherever a bundle installed it.
- `patina update --help`, `patina doctor --help` and `patina migrate --help` print
  their help and succeed; they failed. `patina install --list` keeps its columns at
  the Hermes bundles' longer names.
- The folder `patina ai connect` keeps the services' tokens in is made private as it
  is created; under a permissive umask it was readable by others for a moment (the
  token files themselves always were the user's alone).
- When Nextcloud's server dropped the connection while `patina install` or `patina
  update` fetched Euro-Office's signing key, patina wrote an empty key in place of the
  good one, and apt refused Euro-Office's updates until the next run. It keeps the key
  it has now and says so.
- In Try patina for Windows, logging in automatically (the installer's checkbox)
  started the Wayland session, where copy and paste with Windows does not work; it
  starts Plasma (X11) now, like the login screen. The installer writes the automatic
  login to `/etc/sddm.conf.d/kde_settings.conf`, where Plasma's Login Screen settings
  keep it, rather than `/etc/sddm.conf`, which SDDM reads after every other file, so
  the device's own file chooses the session.
- The installer's progress bar keeps its percentage readable once the bar passes it:
  the light figures stood on the neon green and vanished from half way on. The bar is
  filled translucent now, with a glowing leading edge.
- `patina doctor` reports a kortex that its own `uninstall.sh` removed, and the next
  `patina install` installs it again; both went by the release patina had recorded,
  which the uninstall leaves. A `git` recipe in `manifest/upstream.yaml` names the
  files its install leaves (`data_files`), and they are checked as well.

## [0.1.0-alpha.4] - 2026-10-29

The fourth alpha, for testers, with what the first run through Try patina for Windows
showed: the installer asks for the apps and the theme, shows a tour of patina while it
installs, and the boot menu shows the name in block letters. The amd64 image comes
with the release, as with the third.

### Added

- Try patina for Windows: TryPatina.exe (patina-os/win-emulator) runs patina in a
  virtual machine on a Windows PC, installed from the released image. Inside that
  machine `patina install` adds spice-vdagent, so copy and paste works between Windows
  and patina, and the login screen offers the Plasma X11 session first, the one
  spice-vdagent shares a clipboard in (`devices/try-patina-windows/`).
- The installer asks for the apps (Standard or Minimal), more apps (Zed and Tauon,
  ArtCraft, the agent tools) and the theme (each pictured in its own colours), next to
  the AI agent, and hands the answers to the first boot, which then runs without a
  question; only a cloud agent still asks its provider and key there.
- Device detection: a device's `detect` map names fields of `/sys/class/dmi/id`;
  `patina install` adds a detected device's `extra_packages` and its `system/` files,
  and `patina doctor` checks them.

### Changed

- The boot menu shows patina in block letters, large and centred, with the menu as a
  column under it, at 800x600 as on a wide screen.
- The installer's slides are a tour of patina instead of the wordmark on a wallpaper:
  welcome, the desktop, the command palette and kortex (with the screenshots the
  desktop workflow takes every release), the apps, the three promises, and the thanks.
  They follow the landing page's dark style: black, green as the one accent, headlines
  in Sora, no contour map. Each stays ten seconds instead of Calamares' two.

### Fixed

- The installer set up the login screen before SDDM was installed and failed to set
  the hardware clock (Debian 13 moved `hwclock` to `util-linux-extra`): both steps run
  after the packages now, and `util-linux-extra` is one of them.
- The package step looked stuck for half an hour: apt shows nothing while it runs, and
  Plasma, the fonts, the firmware and the base tools were one install. They are five
  now, smallest first, so the progress bar and the step's name move between them.
- Systems installed from the image get Debian's shim and GRUB updates on the EFI system
  partition: GRUB goes to `EFI/debian` (it went to `EFI/Debian_GNU-Linux`, which
  Debian's packages never update) with `grub-efi-<arch>`, whose maintainer scripts
  reinstall it, and shim is also put at the removable path, so a machine whose
  firmware loses its boot entries still boots, with Secure Boot or without. Calamares'
  own fallback copy, a GRUB image only Debian signs, is gone.
- kortex 0.1.2 in the command palette: the answer grows on screen in a real KRunner
  (it stayed at its first snapshot), a request opencode cannot list, such as a web
  fetch, is shown and answered like any other, the first `ai` after a pause takes about
  3 s instead of 12, and a long command is shown whole before Allow. Its D-Bus name is
  `io.github.patina_os.kortex` now. `patina update` installs it where kortex is
  installed.

## [0.1.0-alpha.3] - 2026-10-29

The third alpha, for testers, and the first with the installer: the amd64 live image
comes with the release, the one that passed its manual install in a VM. The arm64 image
stays in CI until its own install check.

### Added

- The installer for testers: the release carries `patina-amd64.hybrid.iso` and its
  `SHA256SUMS`. Boot it in an x86_64 VM, answer the installer, and first boot runs
  `patina install`; `docs/vm-run.md` has the run as step 2b, and the test report form
  a box for it.
- Every mark as a picture: `branding/export/` now has the large and the small icon,
  the lockup of mark and name, the text mark and the block-letter name as PNG
  (transparent) and JPG (on black) at 512, 1024 and 2048 px, the small icon from 32 px
  up, for slides, avatars and press. `branding/export/README.md` shows them all.

### Changed

- The command palette, the start menu and the other popups are a darker glass: 60 %
  of the window colour (near black in the dark mode, lavender white in the light one)
  instead of 40 %, so the wallpaper glows through less. The installer's sidebar
  follows, as its glass is the start menu's.
- The popups' edge is a light hairline of the text colour (`start_menu.rim`, 12 %)
  that follows the rounded corners, instead of Breeze's darker line along the sides.
- The selected row of the command palette, the start menu and the tray popups is a
  faint tint of the accent inside a thin edge (`start_menu.selection`, 10 %) instead
  of Breeze's solid-looking green; apps keep their selection colour.
- kortex 0.1.1: its icon in the command palette is a solid green summit, the survey
  point of the mark, instead of a tile with an outline and a prompt line. `patina
  update` installs it where kortex is installed.
- datum uses Papirus too, so its folders take its accent and its apps the glyphs.
- Inactive window titles are in the dimmer text colour (`base04`) instead of the
  comment colour, readable at about 5:1.
- The live boot menu marks the selected entry in the accent, and its wordmark sits
  inside the part a 4:3 screen keeps.

### Fixed

- `patina update` ends with an unattended `patina install` of the bundles installed on
  the machine, so what the bundles, the system files and the app settings gained since
  arrives with an update too (Firefox's privacy policies, for instance, never reached
  machines installed before them). A re-run of `patina install` and its questions start
  from the bundles installed so far instead of the defaults, so an update never adds a
  bundle the user left out.
- The AI agent asks before `cat`, `ls`, `git diff` and `git log`, which could overwrite a
  file with a redirect or `--output` without asking, before any command with a redirect,
  and before it fetches a web page. A migration takes the old rules out of
  `opencode.json`.
- The installer's Done restarts into the new system: unticking "Restart now" only
  brought the installer back to its first page, which looked like a failed install.
- The image has a Wi-Fi step: a computer offline with a Wi-Fi card gets NetworkManager's
  `nmtui` in the palette before the installer, which needs the internet and has no page
  to join a wireless network.
- The shortcuts that launch an app (Meta+Return, Meta+B, Meta+E, Meta+A, Meta+K and
  Print) fire on Plasma 6: they were written in Plasma 5's form, which Plasma 6 reads
  as a sequence of three keys that cannot be typed. Meta+Space opens KRunner, whose
  entry Plasma 6 keeps outside the apps' directories. `patina update` renders them
  again.
- The first `patina install` on a stock Debian asks its questions: it installs gum
  for them first instead of going on with the defaults.
- `patina install` finds `sysctl`, `update-initramfs` and `update-grub` in the sbin
  directories, which a Debian user's PATH lacks, so the boot and initramfs tuning is
  applied on Path A.
- The Plasma splash shows the wordmark as drawn: it is a rendering now, as Qt drew the
  SVG in the wrong fonts and cut off its last letter.
- `patina keys` and `patina credits` use the accent of the theme and mode in use.
- In the light mode the marks in the terminal (the fastfetch greeting, `patina help`,
  `patina credits` and the install questions) print their letters black and the ▲ in
  aurora light's green; they were white on white.
- `patina theme install` accepts licence expressions such as aurora's
  `LicenseRef-Pexels AND CC-BY-SA-4.0`, and switching between two themes whose names
  share a beginning leaves nothing of the other behind.
- The image's installer mounts `/proc`, `/sys`, `/dev` and `/run` in the new system
  (`mount.conf`), without which the bootloader step failed and stopped the install.
- The installer's slides fit its window, the AI page and the third slide are set in
  Source Sans 3 instead of a serif, the AI page's texts no longer show Markdown, and
  the screen no longer goes black during a long install.
- `iso/live/build.sh` sets its own umask, so a build from a shell with umask 0 makes no
  world-writable files in the image.

## [0.1.0-alpha.2] - 2026-10-28

The second alpha, for testers, and still Path A only. It carries what the first run on
a Debian 13 VM found: the AI agent is opt-in, Zed and Tauon moved to an opt-in extras
bundle, the bar no longer floats, only kitty is see-through, and the start menu and the
installer are glass. The live image passed its first manual install in a VM; the images
stay in CI until the first release past the alphas.

### Added

- Credits: `patina credits` names and thanks the people and projects patina is made
  of: Debian, KDE and the apps, opencode, Ollama and Anthropic, the artists of
  aurora's wallpapers and the type designers, the platforms, and CachyOS and Omarchy,
  which inspired it. The list is data
  (`docs/credits.yaml`); the installer's last slide shows its names, Plasma's About
  this System shows patina as the variant with a pointer to the command, and the
  README has a Credits section.
- The everyday apps in the default desktop bundle: Firefox ESR as the browser, with
  telemetry, studies, Pocket and sponsored content off by policy; Tauon for music
  (Flathub), Haruna for video, Gwenview for images and Okular for PDFs, each with its
  monochrome glyph in the start menu.
- An opt-in `artcraft` bundle: the launcher of the ArtCraft suite (PhotoCraft,
  WordCraft and 11 more free, alpha counterparts of Adobe's and Microsoft's apps). You
  pick the apps in the launcher, which installs and updates them; it gets a menu
  entry. Upstream `binary` recipes may now be an AppImage.
- An AI agent as part of the install. `patina install` asks after the bundles, and
  the image's installer has a page of its own for it: opencode with a model on this
  machine (Ollama with a model you pick from those that fit the memory,
  Nemotron 3.5 Bolt E4B recommended from 16 GB and Ministral 3 3B below, Ministral 3
  8B and 14B and Qwen 3.5 offered too), with a cloud provider you pick (Mistral and
  other European providers first; the key stays in opencode's login), or none.
  `PATINA_AI`, `PATINA_AI_MODEL` and `PATINA_AI_PROVIDER` answer it for unattended
  runs, the answer is kept for the next run, and `patina doctor` shows it.
  It reads freely and asks before it changes a file, runs a command or reaches a
  server, and `defaults/agent.md` tells it how a patina desktop is changed. Meta+A
  opens it without the agents bundle now.
- The agent in the command palette: with either AI answer, `patina install` installs
  [kortex](https://github.com/patina-os/kortex) 0.1.0, so `ai` and a request in KRunner
  (Meta+Space) asks the agent, shows the answer there and every action it wants to take
  with Allow once, Always and Deny. Upstream recipes gain a `git` method for it: a
  tagged release installed by its own install script.
- `patina ai` turns the AI agent on or off after the install: `patina ai on local`
  or `on cloud` installs it (through `patina install --bundles ai-local` or
  `ai-cloud`), `patina ai off` takes Meta+A, its launcher and `ai` in the command
  palette away again and says how to remove Ollama, `patina ai` alone says which one
  this machine has.
- A `minimal` bundle, the small alternative to desktop: kitty and Firefox ESR only.
- An `extras` bundle, opt-in: the Zed editor and Tauon from Flathub.
- kitty greets every new window with fastfetch and the mark, through two lines added
  once at the end of `~/.bashrc` and a file in fish's `conf.d`.

### Changed

- The project lives at github.com/patina-os: patina, kortex and the landing page moved
  with the account's new name. Clone from `https://github.com/patina-os/patina.git`.
- With the artcraft bundle, the ArtCraft Launcher is among the start menu's
  favourites, after kitty and Zed.
- kitty keeps its text 10 points off the window's edges and its background a little
  more see-through (98% on top of the windows' own opacity); the text stays opaque.
- The command palette (KRunner, and kortex's `ai` in it) opens in the middle of the
  screen instead of at the top. `command_palette.position` in
  `defaults/settings.yaml` sets it back to `top`.
- `start_menu.style: dashboard` in `defaults/settings.yaml` opens the start menu as
  Plasma's Application Dashboard, full screen and centred, instead of the menu above
  its button (`popup`, the default). The dashboard comes with `plasma-widgets-addons`,
  now in the desktop bundle; without it the renderer keeps Kickoff. It arrives with
  `patina theme set <name> --layout`, which lays out the panel again.
- aurora's light mode has its own DeepMind wallpaper from Pexels, a white and violet
  picture of the same series as the dark one (`deepmind-light.jpg`); the light contour
  map is its second.
- The AI agent knows patina's app bundles: asked for PhotoCraft, it offers
  `patina install --bundles artcraft`, which brings the ArtCraft Launcher
  (`defaults/agent.md`).
- The AI agent is opt-in: the install's question and the installer's AI page offer no
  agent first (`ai.mode: none` in `defaults/settings.yaml`); a local model meant
  several GB of downloads nobody had asked for yet.
- Zed and Tauon left the desktop bundle for the opt-in extras bundle: their Flathub
  runtimes (the Freedesktop SDK and GNOME's platform) took over 2 GB, which filled a
  20 GB VM. The desktop bundle's one Flathub app is Element.
- The look is part of the base bundle: the fonts, the Papirus icons and the start
  menu's dashboard come with every install, whichever app bundles it takes.
- The bar sits along the bottom edge and stays there (`panel.floating: false`): a
  floating bar jumped when a window was maximised. A migration lays out the panel
  again.
- Only kitty is see-through, by its own background (95%); the KWin rule that made
  every window a little transparent is off (`windows.opacity` 100), so Firefox and
  the other apps stay opaque.
- A new window opens at the size of `windows.size` even when the app remembers being
  maximised (Firefox on a small screen); maximising it afterwards still works.
  kitty no longer remembers its own size, so it opens at that size too.
- `~/.local/bin` is on the PATH of the whole session
  (`~/.config/environment.d/60-patina.conf`), so `patina` and the tools it fetches are
  found in every terminal right after the install.
- Bundle descriptions are short enough for an 80-column terminal; lint checks it.
- The start menu is glass: where KWin blurs behind it, its background is 40% opaque
  instead of Breeze's 85% (`start_menu.glass`), and KWin's Blur and Background
  Contrast effects are turned on where they were off, so the wallpaper's colour glows
  through. Its category icons take the accent, the labels and the apps' icons the text
  colour (`start_menu.icons: accent`, or `text`). It shows the apps by their names
  alone, in compact lists, with one power button whose menu holds sleep, restart and
  log out.
- The user's picture is the small patina mark while it is Debian's swirl, set through
  AccountsService so the login screen shows it too; a picture patina set before is
  replaced.
- The installer looks like the desktop: its sidebar and the bar of Back, Next and
  Cancel are glass over the wallpaper, blurred under the sidebar, with the start
  menu's grain over the background. The mark in the sidebar has room around it, and
  the steps below it are spaced and inset. The current step is a faint green with
  green text instead of a solid green block, and the icons of the language list, the
  welcome page's links and About are green.
- The installer starts in British English; its first page still offers every other
  language.
- The README's screenshots show the new look, taken by CI: the installer's glass
  sidebar in British English, kitty as the one see-through window, and the glass start
  menu with its green category icons and the mark as the user's picture.

### Fixed

- Themes installed with `patina theme install` lived in `~/.local/share/patina/themes`,
  which is the checkout's own `themes/`: every theme was listed twice as installed,
  the install's theme question preselected amethyst instead of the default, and
  `patina theme remove` could delete one of patina's own themes. They now live in
  `~/.config/patina/themes`; the fastfetch mark and the start menu's button moved from
  the checkout to `~/.local/state/patina`. A migration moves what an earlier install
  put there.
- On a desktop that was logged into before patina, the start menu kept Plasma's
  favourites (Discover, Dolphin, System Settings, the browser): patina's only seeded
  an empty store. `--layout` (the first install, the migration) now replaces Plasma's
  defaults with patina's through the activity manager; your own stay.
- KDE's splash showed after login: applying the look-and-feel package reverted the
  splash setting. It is set again afterwards.
- One Flathub app that fails to install (no disk space, Flathub unreachable) no longer
  stops the install: the others follow, and the end says which are missing.
- The installer's sidebar was set in Qt's fallback font instead of Source Sans 3: the
  live system's fontconfig now makes the layer's fonts the standard ones.

### Removed

- amethyst, the first theme. A machine still on it moves to aurora with the next
  `patina update`.

## [0.1.0-alpha.1] - 2026-10-26

The first alpha, for testers. It covers Path A only: Debian 13 with Plasma, `git clone`
and `patina install`; the live image is built and boot-tested in CI but not handed out.
patina has run in CI containers and a headless Plasma session, not yet on a real
desktop: that run, `docs/vm-run.md`, is what testers do. "Testing the alpha" in the
README says how, and the test report form on GitHub takes the results.

### Added

- A test report form for the alpha's testers (`.github/ISSUE_TEMPLATE/`), following
  the steps of `docs/vm-run.md`.
- The aurora theme, the new default, made for OLED screens: true black, so those pixels
  stay off, with panels one step above it; neon green as the accent (selections,
  focus, the active window, the cursor, the splash line) and violet as the second
  colour (hover, glows, the end of gradients); a contour map that glows green at its
  summit and turns violet towards the edges, drawn once and kept as SVG artwork
  (CC-BY-SA-4.0). datum and amethyst stay as options.
- A light mode. `patina theme mode light` switches the current theme to its light
  palette, `patina theme mode dark` back, and the choice holds for every theme set
  later (`mode: dark` in `defaults/settings.yaml` is the default, `PATINA_MODE`
  overrides). A theme carries its other mode as data, a `light:` block with its own
  palette, wallpapers and Plasma hints; aurora has one. The boot menu, the installer,
  the splash and the login screen stay dark in either mode. `patina theme list` shows
  which themes have both.
- Themes name their accent: `accent` and `accent_alt` in `theme.yaml` point at palette
  keys (`base0E` and `base0F` when left out), so a green accent keeps green strings and
  violet keywords in the terminal and in code. A migration renders the theme already
  set once more.

- The terminal tools follow the theme. A new renderer, `desktops/terminal/`, runs for
  every desktop before the desktop's own: kitty and the fastfetch greeting move there
  from the Plasma renderer, btop gets a theme file from the palette, neovim a colour
  scheme that turns on when your configuration chose none, and bat, git-delta and fzf
  draw with the terminal's colours, which kitty takes from the theme (eza, starship,
  lazygit and atuin already did). A btop theme or neovim colour scheme you picked
  stays. `patina doctor` checks the terminal colours.
- The Hyprland add-on's contract records what Omarchy shows power users and where
  patina differs: the same theme and the same chords as on Plasma, an agent
  workspace, a `patina menu` over the system's terminal tools from Debian's archive.
  It still waits for Debian 14 (roadmap, Phase 7).

- A cheat sheet: `patina keys` lists patina's keys from `defaults/keybindings.yaml`
  (now with a `names` map in words) and Plasma's own essentials (`cheatsheet` in
  `desktops/plasma/actions.yaml`). The new `keys` action, Meta+K, opens it in kitty.
- Themes from git: `patina theme install <git-url>` fetches a theme kept in a repository
  of its own (`patina-<name>-theme`) into `~/.local/share/patina/themes/`, keeping
  only data and checking the name, the palette and every value that reaches
  configuration; `patina theme update` fetches installed themes anew, `patina theme
  remove <name>` deletes one. `patina theme list` and the install questions show them.
- The datum theme, the new default: graphite, the ice blue of contour lines and one
  coral accent (`base0E`), with a contour map around a survey point as its wallpaper,
  drawn once and kept as SVG artwork (CC-BY-SA-4.0). amethyst stays as an option.
- `docs/design/futures.html`: the eight directions of the October 2026 redesign
  (Perigee, Sodium, Phosphor, Nacre, Sirocco, Canopy, Cascade, Datum) with mockups,
  palettes, type and what each would cost to ship, kept as candidates for more themes.
- A migration for installed machines: `patina update` runs `patina install` once more,
  which installs the new fonts and renders the theme already set again.
- The image's boot test takes a screenshot of the installer screen through QEMU's
  monitor and the `iso` workflow uploads it with the serial log. The README shows the
  amd64 one from `docs/screenshots/`.
- The `desktop` workflow takes a screenshot of the finished desktop: `patina install`
  as a user in a Debian 13 container with Plasma, then `desktops/plasma/screenshot.sh`
  runs a Plasma X11 session on a virtual framebuffer (Xvfb, software OpenGL), applies
  the theme inside it, opens kitty with the fastfetch greeting and grabs the screen.
  It runs on pull requests that change the look and by hand; the README shows its amd64
  picture from `docs/screenshots/`.

- A start menu of patina's own: the patina mark as its button, AI and self-hosting
  first. Two folders, AI (the agent, Claude Desktop) and Self-hosting (Nextcloud,
  Element, Euro-Office, Thunderbird, KeePassXC), and the same apps, then kitty and Zed,
  ahead of Plasma's favourites in a grid (`start_menu` in `defaults/settings.yaml`).
  An existing bar gets the new button with `patina theme set <name> --layout`.

- One colour for every app: aurora's icon theme puts a monochrome Papirus glyph in the
  text colour in place of each app's icon (a terminal, a cloud, a key; a generic one
  for apps without a glyph of their own), in the bar, the start menu and the title
  bars (`mono` in `desktops/plasma/icons.yaml`).
- A slight grain on the start menu and the other panel popups (`start_menu.grain`, 6 %
  by default), from a small Plasma desktop theme over Breeze that replaces only the
  popup backgrounds.
- Wallpapers may be JPEG; the renderer and the image build turn them into PNG.
- The block-letter name as a picture: `branding/export/` holds `wordmark.txt` drawn as
  outlines, as SVG and PNG (512 and 1024 px), transparent and on aurora's black, so
  it looks the same where its characters or fonts are missing.

- Windows are a touch see-through: 97 % opaque while active, 92 % while not, as a
  KWin rule the renderer writes (`windows.opacity` in `defaults/settings.yaml`; 100 for
  both turns it off). A migration renders the theme again.

### Fixed

- A first login shows the theme's wallpaper: the panel layout sets it, since Plasma
  does not take it from the look-and-feel package then.
- The desktop takes the theme's colours. The renderer set the colour scheme's name but
  left copying its colours to `plasma-apply-colorscheme`, which does nothing for a name
  already set and nothing at all without a display, so title bars, the bar and KDE's
  apps stayed in Breeze's blue and light grey. The colours now go into `kdeglobals`
  key by key, and a palette change or a mode switch arrives too.
- The installer's welcome page shows the wordmark in Sora with its mark intact: it gets
  a rendering of `wordmark.svg` instead of the SVG, which Calamares drew without its
  fonts.
- The README's header shows the typeset wordmark; the block letters fell apart in the
  fonts browsers use for code.

### Changed

- The bar's icons stand equally tall: the renderer crops each app's glyph and the
  start menu's mark to what they draw and sets them at one height, so a circle, a
  cabinet and a row of dots no longer differ in size.
- The desktop screenshot shows kitty split in two, the fastfetch greeting beside btop.
- The installer's welcome page and the README's header show the name in block letters
  (`branding/export/`); the boot menu, the slides and the splash keep the typeset
  wordmark.
- aurora's wallpaper is a Google DeepMind visualisation from Pexels (`deepmind.jpg`,
  under the Pexels licence, credited in the theme's README), the one third-party
  wallpaper; the glowing contour map is the second.
- aurora's icons are Papirus (Papirus Light in the light mode), with its folders and
  the file manager's icon recoloured to the theme's accent by the renderer
  (`desktops/plasma/icons.yaml`); its monochrome icons follow the colour scheme. A
  migration installs `papirus-icon-theme` and renders the theme again.
- The README's screenshots show aurora: the installer's welcome page and the desktop,
  taken by CI, now with the DeepMind wallpaper, the one-colour icons and the
  installer's wordmark in Sora. Its header centres the wordmark and shows the status
  of the smoke and lint workflows, the licence and the Debian base as badges.
- The marks take aurora's colours: the rings deep violet, violet and lavender, the
  word white, the survey point ▲ green, in `wordmark.svg`, the icons, the terminal
  greeting and `patina help`.
- The cursor and the active tab in kitty, focus and hover in Plasma's colour scheme
  follow the theme's accent and second colour in every theme.
- The name is patina, without the 21. Everything follows: the clone at
  `~/.local/share/patina`, state in `~/.local/state/patina`, the system files, units
  and generated files named `patina-*`, the installer's branding, and the screen
  wordmark, where the coral survey point ▲ is now the one accent. Theme repositories
  are named `patina-<name>-theme`. No migration moves an existing install: reinstall,
  and remove the files still named `patina21` by hand.
- The brand is redesigned, as a mark and a name. The mark is text: a summit drawn as
  contour rings shaded with the letters of patina (i, t, n, a), the word as the summit
  line and the survey point ▲ in coral (`branding/logo.txt`, 23x9, ASCII plus that one
  character). fastfetch, the console and the first-boot screen show it, in the brand's
  colours where the terminal has them. The name is `branding/wordmark.txt`: patina in
  block letters traced from Sora with the ▲ as the dot of the i and two contour lines in
  braille, shown by `patina help`, the install questions and the README.
  `branding/wordmark.svg` sets the mark beside patina in Sora ExtraBold for screens;
  `icon.svg` is the mark as a large icon and `icon-small.svg` as dots, which replaces
  `wave.svg` as the square mark.
- The interface font is Source Sans 3 instead of Inter (`fonts-adobe-sourcesans3`), in
  Plasma, GTK, the login screen, the installer and its window manager; the wordmark
  needs Sora (`fonts-sora`). Both join the desktop bundle, the live image and the
  packages the installer adds. The bar floats by default (`panel.floating: true`).
- The smoke test finds the default theme's wallpaper by name instead of expecting
  amethyst's, and the lint check for copies of the mark leaves `docs/design/` alone.
- The roadmap is renumbered into seven phases in the order they are finished: core
  commands, theming, the branded install (TUI, first boot, image), ARM hardware, the 0.1
  release, Debian 14, the Hyprland add-on. Two open decisions are settled: the TUI helper
  is `gum`, the office suite is Euro-Office, from Nextcloud's signed apt repository until
  Flathub carries it. Every file that cites a phase number follows.
- The desktop bundle grows by kitty (Ghostty once Debian carries it), the developer
  tools fish, starship, bat, eza, fzf, ripgrep, lazygit, btop, zoxide, atuin, git-delta,
  neovim and fastfetch from Debian's archive, and Zed from Flathub. The roadmap settles
  the first theme as purple with generated artwork, and the agent tools' desktop
  integration as a shortcut, a terminal profile and Ollama as the local backend.
- The system tuning CachyOS ships as configuration (zram, I/O schedulers, memory
  sysctls, journald and systemd limits, a lean boot) is adopted as data for every
  install, and the Plasma-side speed settings become curated defaults (roadmap, Phases 1
  and 2). The base bundle names `systemd-zram-generator` and `irqbalance`.
- The logo wordmark is redrawn in a bold block letterform; the patina wave is kept and the
  tagline is dropped. Still plain 7-bit ASCII within 60 columns, so it renders on a
  serial console and in a GitHub README. `branding/logo.txt` stays the only copy; the
  README headers follow it. `patina help` prints the mark with a pink-to-purple
  gradient on an interactive terminal (24-bit colour, honouring `NO_COLOR`); the file
  itself stays colourless so `/etc/issue.d`, serial consoles and the README are clean.
- The base is Debian stable (Debian 13 today) instead of openSUSE Tumbleweed, decided
  before anything shipped: third-party installers, vendor packages and manuals assume
  apt, and Debian serves the project's top priorities at least as well. Canonical
  package names are now Debian's; `manifest/backends/apt.yaml` is the reference
  backend, `zypper.yaml` stays as untested data. README, CLAUDE.md, roadmap, branding
  and hardware notes, the logo tagline and every README follow.
- The image is a small live image built with Debian's live-build, installed by
  Calamares with patina branding; Plasma and the base bundle are fetched from Debian's
  mirrors during the install. It replaces the KIWI description, Agama profile and Open
  Build Service plan under `iso/`. Built and boot-tested by the new `iso` workflow,
  attached to a tag's GitHub release only when the boot test passed.
- CI runs the smoke test in Debian 13 containers and resolves every package the
  manifest and the image name against Debian's archive with an apt dry run.
- The Nvidia N1X row in `docs/hardware.md` and the roadmap now carries the retail name,
  RTX Spark: the laptops are on sale since October 2026, Windows only, and wait for the
  platform patches to reach Debian's kernel.

### Added

- One look from the boot menu to the desktop (roadmap, Phase 3). Every surface before
  the desktop takes its colours from the default theme's palette, rendered at build or
  apply time, never typed by hand: the live image's GRUB menu (a theme and a splash
  live-build takes over its stock files), the Calamares installer (a Qt stylesheet for
  every page down to the partition editor, the wordmark on the welcome page, the wave in
  the sidebar, the theme's wallpaper veiled behind every page, three still slides while
  it installs, an openbox theme for its dialogs), the SDDM login screen (the theme's
  first wallpaper, written to `/usr/local/share/patina/login.png` with the Breeze
  theme's override through the backend's one sudo path; Breeze with Inter and the
  theme's cursor from `defaults/system/sddm.conf.d/`), the Plasma splash (the wordmark
  and one accent line, `templates/splash.qml` in the look-and-feel package) and the
  fastfetch greeting of a new terminal (the ASCII mark in its gradient). The templates
  live under `iso/live/templates/` and `desktops/plasma/templates/`, filled by the
  theme loader and template filler now shared in `bin/lib.sh`; `iso/live/assets.sh`
  renders the image's files, and the smoke test runs it and checks them.
- The typeset wordmark, patina in Inter with the wave under it (`branding/wordmark.svg`,
  and `wave.svg` for a square icon), the mark of every screen; the ASCII mark in
  `branding/logo.txt` stays the mark of every terminal surface. Inter and JetBrains Mono
  become the layer's fonts (`defaults/settings.yaml`), from Debian's archive through the
  desktop bundle, the installer's package list and the live image.
- The `patina install` questions (roadmap, Phase 3): on a terminal, without `--bundles`
  or `--all`, the install asks the theme and the app bundles with `gum` (in the base
  bundle), shows a summary and waits for a yes, then prints a section line before each
  part while apt's and flatpak's own output stays visible. `--unattended`, the
  first-boot contract and CI take the same path as before.
- Theming (roadmap, Phase 2). `desktops/plasma/apply.sh` renders a theme and
  `defaults/` into Plasma's configuration for the user: a colour scheme with the
  theme's accent, Konsole and kitty profiles, wallpapers as Plasma wallpaper packages
  (SVG rendered at 3840x2160 with `rsvg-convert`, hence `librsvg2-bin` in the base
  bundle), a look-and-feel package so a fresh login starts in the theme, GTK and
  Flatpak consistency, the global shortcuts from `defaults/keybindings.yaml` through
  `desktops/plasma/actions.yaml`, the speed settings and fonts from
  `defaults/settings.yaml`; inside a session it applies live. `patina theme
  list|set|current` switches themes and back without leftovers; `patina install`
  applies the default theme or `PATINA_THEME=<name>`; `patina doctor` reports it.
- `themes/amethyst`: the first theme. A purple palette on a deep aubergine background
  that continues the logo's pink-to-purple gradient, and two abstract wallpapers drawn as
  SVG (`drift`, `bloom`), CC-BY-SA-4.0.
- The curated defaults: Meta plus one key for terminal, search, browser, files, close,
  overview and lock, Print for screenshots, Meta+A for the agent CLI in its own kitty
  profile (opencode by default, only with the agents bundle); half-length animations,
  KWin's lowest-latency policy, Baloo on file names under home only, and the Wayland
  session as the login screen's default (`defaults/system/sddm.conf.d/`).
- The desktop's shape as data (`defaults/settings.yaml`, `windows` and `panel`): a
  centred bar with the launcher and the task icons in the middle as on Windows 11, the
  files, browser and terminal pinned, written as the look-and-feel package's layout
  script so a fresh login starts with it; the first `patina install` inside a session
  applies it, and `patina theme set <name> --layout` brings it back later. New windows open centred, and a KWin rule gives
  every new main window 70% of the screen at its first appearance.
- The smoke test checks the rendered theme, that setting it again changes nothing, and
  that a copy of the theme pack renders and switches back cleanly.
- The core commands (roadmap, Phase 1). `patina install` installs the chosen bundles
  (`--bundles`, `--all`, `--list`; `--unattended` or `PATINA_UNATTENDED=1` for the
  first-boot contract): Debian packages through the apt backend, flatpaks per user from
  Flathub, the upstream recipes (the Go `yq` binary, npm and uv tools, install scripts,
  signed upstream apt repositories in deb822 form), the system tuning files from
  `defaults/system/` and the app settings from `defaults/apps.yaml`. It fetches `yq`
  itself, drops `sudo` when already root, runs twice without changes and records the
  install under `~/.local/state/patina/`. `patina doctor` reports the base, the tools,
  missing packages, flatpaks and upstream tools, the tuning files and pending migrations;
  `patina migrate` runs pending migrations, `patina update` pulls and then migrates.
- Euro-Office joins the desktop bundle, from Nextcloud's signed apt repository (the
  signed builds are published as Nextcloud Office, amd64 and arm64). Claude Desktop's
  recipe is verified against Anthropic's repository. Every upstream recipe names the
  command or package it leaves behind.
- `defaults/system/`: the tuning after CachyOS's configuration, as the files `patina
  install` writes under `/etc`: zram with zstd, I/O schedulers per device type, the
  memory sysctls, a journald cap, shorter stop timeouts, systemd-oomd, background THP
  defragmentation, a one-second GRUB menu, a `MODULES=dep` initramfs. The base bundle
  names `systemd-oomd`, which Debian packages apart from systemd.
- `defaults/apps.yaml`: Zed with telemetry and AI off, opencode pointed at Ollama on
  this machine.
- The smoke workflow runs `patina install` unattended, twice, then `patina doctor`, in
  the Debian 13 containers on both architectures.
- `devices/snapdragon-x-elite/`: the first ARM laptop entry (roadmap, Phase 4), data
  only and untested: the models with their device trees, the firmware packages from
  Debian's archive, and the manual validation procedure after the Debian wiki. The
  Snapdragon X2 Elite and Nvidia N1X rows in `docs/hardware.md` record why they wait.
  The smoke test now resolves the packages devices name against Debian's archive too.
- `manifest/backends/dnf.yaml` and `pacman.yaml`: Fedora and Arch backends as untested
  data next to the openSUSE one, with the name maps for today's bundles (roadmap,
  "Later").
- `desktops/hyprland/README.md`: the contract for the Hyprland add-on, and why it waits
  for Debian 14 (Debian 13 carries Hyprland only in backports).
- The roadmap's "Later" section says what a Debian 14 move touches.
- The first images: the amd64 and arm64 live images build with live-build and
  Calamares 3.3 as Debian 13 ships them and boot to the installer screen in QEMU
  (roadmap, Phase 2 and 3). The `iso` workflow builds both natively, on GitHub's x86_64
  and aarch64 runners, boot-tests both and runs on every pull request that touches the
  image. The boot test falls back to CPU emulation where a runner has no KVM.
- `devices/raspberry-pi-4/`: the first device entry (status untested, data only) with
  the manual validation procedure for Path A on a Raspberry Pi 4.
- `manifest/bundles/agents.yaml`: the agent tools as an opt-in bundle (Claude Code,
  Codex CLI, opencode, Claude Desktop, Ollama). Claude Desktop comes from Anthropic's
  own signed apt repository, the only form it ships for Linux.
- Upstream recipes for the Go `yq` (Debian packages the Python one) and `uv`.

### Removed

- The openSUSE ISO scaffold (`iso/agama/`, `iso/kiwi/`, the OBS-based `iso-test`
  workflow and the Agama install test).

- The patina logo: an ASCII wordmark in `branding/logo.txt`, shown by `patina help`,
  in the README, on the ISO console and at first boot.
- Image scaffold under `iso/` (roadmap, Phase 2): first-boot unit and script that run
  Path A, and the live image configuration. Nothing is built yet.
- Repository skeleton: `bin/`, `themes/`, `defaults/`, `desktops/`, `manifest/`,
  `migrations/`, `devices/`, `iso/`, `docs/`, each with a README that fixes its purpose
  and file format.
- `patina` entry point with `help` and `version`; every other command reports that it is
  planned.
- Project documentation: README, CLAUDE.md, roadmap, branding and hardware notes.
- CI: shellcheck and yamllint; smoke run in containers of the base on x86_64 and
  aarch64.

[Unreleased]: https://github.com/patina-os/patina/compare/v0.1.0-alpha.19...main
[0.1.0-alpha.19]: https://github.com/patina-os/patina/releases/tag/v0.1.0-alpha.19
[0.1.0-alpha.18]: https://github.com/patina-os/patina/releases/tag/v0.1.0-alpha.18
[0.1.0-alpha.17]: https://github.com/patina-os/patina/releases/tag/v0.1.0-alpha.17
[0.1.0-alpha.16]: https://github.com/patina-os/patina/releases/tag/v0.1.0-alpha.16
[0.1.0-alpha.15]: https://github.com/patina-os/patina/releases/tag/v0.1.0-alpha.15
[0.1.0-alpha.14]: https://github.com/patina-os/patina/releases/tag/v0.1.0-alpha.14
[0.1.0-alpha.13]: https://github.com/patina-os/patina/releases/tag/v0.1.0-alpha.13
[0.1.0-alpha.12]: https://github.com/patina-os/patina/releases/tag/v0.1.0-alpha.12
[0.1.0-alpha.11]: https://github.com/patina-os/patina/releases/tag/v0.1.0-alpha.11
[0.1.0-alpha.10]: https://github.com/patina-os/patina/releases/tag/v0.1.0-alpha.10
[0.1.0-alpha.9]: https://github.com/patina-os/patina/releases/tag/v0.1.0-alpha.9
[0.1.0-alpha.8]: https://github.com/patina-os/patina/releases/tag/v0.1.0-alpha.8
[0.1.0-alpha.7]: https://github.com/patina-os/patina/releases/tag/v0.1.0-alpha.7
[0.1.0-alpha.6]: https://github.com/patina-os/patina/releases/tag/v0.1.0-alpha.6
[0.1.0-alpha.5]: https://github.com/patina-os/patina/releases/tag/v0.1.0-alpha.5
[0.1.0-alpha.4]: https://github.com/patina-os/patina/releases/tag/v0.1.0-alpha.4
[0.1.0-alpha.3]: https://github.com/patina-os/patina/releases/tag/v0.1.0-alpha.3
[0.1.0-alpha.2]: https://github.com/patina-os/patina/releases/tag/v0.1.0-alpha.2
[0.1.0-alpha.1]: https://github.com/patina-os/patina/releases/tag/v0.1.0-alpha.1
