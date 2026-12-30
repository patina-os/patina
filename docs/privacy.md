# Privacy: what leaves your machine

patina has no account and no telemetry. The software it installs still talks to servers:
for updates, for the time, for the services you use. patina doesn't claim that nothing
leaves the machine. It shows what does.

```sh
patina privacy         # what holds on this machine
patina privacy --all   # the whole list, also software you don't have
```

It changes nothing and sends nothing. You get:

- **Your setup:** where the AI agent's model runs, which services the agent can use,
  your Nextcloud, and whether the disk is encrypted.
- **By itself:** connections that happen without you doing anything.
- **While an app is open:** what each app contacts once you start it.
- **Only when you ask:** updates, installs, the agent's services.
- **Open right now:** how many connections each of your programs has at this moment.

Every server comes with who runs it, in which country, why it is contacted and how to
turn it off.

## What to know

- **Google, through Firefox.** Firefox ESR contacts Google by itself, for lists of
  dangerous websites and for the DRM module Widevine. Turning DRM off in Firefox's
  settings doesn't stop the second one; the list names the two settings that do.
- **Updates come from US companies.** Debian and Flathub hand out their packages through
  Fastly, and patina itself comes from GitHub. patina never looks for its own updates
  unless you run `patina update`.
- **Your DNS server sees names.** Whoever runs it, usually your internet provider, sees
  the name of every server your programs look up, though not what they send.
- **The installer** asks KDE's `geoip.kde.org` once for your region, to suggest a time
  zone.
- **Disk encryption is your choice.** The installer offers it on the disk page and doesn't
  preselect it. `patina privacy` says whether yours is encrypted.

## How the list is made

The list is data: [`defaults/connections.yaml`](../defaults/connections.yaml).

Nothing in it is from memory. An entry has one of two sources:

- **A recording.** On 30 December 2026 we started each app alone in a Debian 13 container
  with patina and logged every name it looked up and every server it connected to, for 25
  seconds to four minutes. The apps were new and had no account.
- **The software's own files.** Its configuration or its program, where a recording
  wasn't possible: the system's timers don't run in a container (time, Debian's and
  firmware updates), and Claude Desktop, Hermes Agent, Ollama, the ArtCraft Launcher and
  Signal were not recorded. Those entries say so.

Who runs a server comes from its operator's own pages. Where they name no company or
country, the entry says that instead of a guess.

Recorded without any connection: the Plasma desktop in its first four minutes, except
Discover's look for updates at Flathub; kitty, KeePassXC, Okular, Gwenview, Haruna,
Dolphin, Neovim, lazygit, atuin, fish and btop.

Not settled yet: whether KDE's crash reporter (DrKonqi) sends anything after a crash
without asking.

## What it can't tell you

- **Websites and content.** The page you open in Firefox, the pictures in a mail.
- **Apps you added yourself.**
- **What an app sends.** The list names the server and the purpose. Connections are
  encrypted, and nobody has read what is in them for this list.
- **The future.** An update of an app can add a server. "Open right now" shows what your
  programs do on your machine today; to be asked before each new connection, install
  OpenSnitch from Debian (`sudo apt install opensnitch`).

Found one that is missing? [Open an issue](https://github.com/patina-os/patina/issues)
with the app and the server.
