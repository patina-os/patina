# The apps

`patina install --list` shows every bundle. The look and the system tuning come with
every install.

## Bundles

| Bundle | Holds | Default |
|---|---|---|
| `base` | the look, the system tuning, btop: every install has it | always |
| `desktop` | Nextcloud client, Euro-Office, Thunderbird, Element, KeePassXC, Firefox ESR, Okular, Gwenview, Haruna, kitty, and a developer kit | yes |
| `minimal` | kitty and Firefox ESR only, for a machine that gets its apps elsewhere | instead of `desktop` |
| `headstart` | a power user's first day: Zed, kew (music in the terminal), ncspot (Spotify in the terminal), Telegram, Vesktop (Discord), Signal, LocalSend, OBS Studio | opt-in |
| `artcraft` | the [ArtCraft](https://craftingapps.org) launcher: free, alpha counterparts of Photoshop, Illustrator, Word, Excel, PowerPoint, Acrobat and seven more | opt-in |
| `ai-local`, `ai-cloud`, `hermes-local`, `hermes-cloud` | the AI agent, opencode or Hermes, local or cloud ([docs/ai-agent.md](ai-agent.md)) | off |
| `agents` | the AI dev tools: Claude Code, Codex CLI, opencode, Claude Desktop, Ollama; mostly proprietary, about 5 GB | opt-in |

`headstart` is opt-in because its services are not European; Element stays the
messenger.

## The default stack

- **Firefox ESR** with telemetry, Pocket and sponsored content off by policy
- **Euro-Office**, the European AGPL fork of ONLYOFFICE
- **Nextcloud client, Thunderbird, Element, KeePassXC**
- **Haruna** (video), **Gwenview** (images), **Okular** (PDFs)
- **kitty** as the terminal
- **Developer kit:** fish, starship, bat, eza, fzf, ripgrep, lazygit, btop, zoxide,
  atuin, git-delta, neovim, fastfetch

bash stays the shell, with starship and zoxide. fish has the same plus atuin's history
on Ctrl+R: `chsh -s /usr/bin/fish`.

Gaming is not a focus.

## Where apps come from

| Source | What |
|---|---|
| Debian's archive | nearly everything |
| Flathub | GUI apps patina doesn't track |
| Nextcloud's signed apt repository | Euro-Office, until Flathub carries it |
| upstream installers (npm, uv, a release) | the agent tools; Anthropic's apt repository for Claude Desktop |
| upstream release (AppImage, pinned in `manifest/upstream.yaml`) | the ArtCraft Launcher, until Debian or Flathub carries it; it installs and updates its apps itself, outside apt |

Every package comes from someone who maintains it. patina builds none.

## One app more, or one app less

A bundle is many apps at once. For one app:

- **Discover** (the start menu's "Discover") finds apps in Debian's archive and on
  Flathub, installs them and removes them. With the Standard bundle it shows Flathub's
  apps too.
- **Ask kortex**, for example "install GIMP". It asks before it installs anything.
- **In the terminal:** `flatpak install flathub <app>` or `sudo apt install <package>`,
  and `flatpak uninstall` or `sudo apt remove` to remove one.

patina never removes an app. An app of a bundle that you remove comes back with the
next `patina update`, which installs the bundles of the machine again.

Discover also says when updates are there and installs them. That is safe: it updates
the same Debian and Flathub packages `patina update` does. `patina update` also updates
patina itself and runs its migrations, so run it from time to time as well.
