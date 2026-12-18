# The welcome

patina's welcome opens at every login: a kitty window split in two, btop beside it. It
shows the first keys, what the install left for later and the patina version running.

Open it any time from the start menu ("Welcome to patina") or with `patina welcome`.
"Don't open at login" turns the autostart off, "Open at every login again" back on.
KDE's own Welcome Center stays off.

## Get ready for work

The basic onboarding (`setup`) goes one step at a time. Pick what you need, skip the
rest.

| Step | What happens |
|---|---|
| **Workplace setup file** | fills in all of the below from your team's legend ([below](#a-workplaces-legend)) |
| **AI agent** | the agent, its provider's login, its services, your instructions, through `patina ai` ([docs/ai-agent.md](ai-agent.md)) |
| **Cloud data** (Nextcloud) | the client's own wizard, your address filled in. Log in in the browser, choose what syncs to `~/Nextcloud`. Installs the client first if the desktop bundle is missing. |
| **Passwords** (KeePassXC) | opens the `.kdbx` it finds in your Nextcloud, one you pick, or a new one there. Then KeePassXC starts in the tray, locks when idle and fills logins in Firefox ESR (KeePassXC-Browser, installed by Firefox's policy; Firefox stops offering to save logins). |
| **Mail** (Thunderbird) | Thunderbird's own wizard. With Nextcloud connected, its calendar and contacts too. |
| **Phone** (KDE Connect) | [below](#your-phone) |
| **git** | name, e-mail, `main` as first branch, and an SSH key with your passphrase; shows the public half for your Git host |

`patina doctor` tells you when Nextcloud doesn't answer, its client isn't running,
KeePassXC's database is gone or git has no name yet.

Beside the onboarding:

- **More apps** adds the bundles you didn't pick, the AI dev tools among them
  ([docs/apps.md](apps.md)).
- **Theme, update and check** switches the theme or its mode, runs `patina update` and
  `patina doctor`.

**Keys:** every list narrows as you type. ↑↓ and Enter pick. Ctrl+C or "← Back" goes one
question back, here as in `patina ai` and `patina install`.

## Your phone

KDE Connect over your Wi-Fi. No account, no cloud.

1. KDE Connect comes with Debian's Plasma, but patina keeps it from starting at login
   until you pick this step. Where it is missing, the step installs it from Debian.
2. It shows the phone app's page as a QR code.
3. It looks for your phone for a minute while you open the app, then lists what it
   finds; you pick yours.
4. Both screens show the same key; you confirm.

Then your phone's notifications show on the desktop, what you copy is on the phone's
clipboard, and files go both ways. The agent can send a file to it, and asks first.

Android does all of it. On an iPhone the app works only while open and shows no
notifications on the desktop.

![A drawn mock of the phone step: the welcome shows a QR code, finds the phone, both screens show the same key, then a phone's message shows on the desktop and kortex sends a file to the phone](design/phone-step.gif)

<sub>A drawn mock, not a screenshot. The film: [`phone-step.mp4`](design/phone-step.mp4);
its page: [`phone-step.html`](design/phone-step.html).</sub>

## A workplace's legend

One YAML file a team hands a new colleague, holding what the steps above ask: the
Nextcloud's address, the mail domain, where SSH keys go, VPN files, bundles, the agent's
services.

```sh
patina legend acme.yaml           # check it, show it, then apply it after a yes
patina legend --check acme.yaml   # only show it
patina legend                     # what of yours is still open
```

Applying it asks for each bundle it names, imports its VPN files (WireGuard or OpenVPN,
beside the legend, each person's own) into NetworkManager, connects the agent's
services, and opens the onboarding with the values filled in. Every step still asks.

- **Values only.** Never a command, a password or a key.
- **Local only.** A file you were given, never an address patina fetches.
- **No AI.** A legend never turns on an agent; that stays your choice.

Copy [`defaults/legend/_template.yaml`](../defaults/legend/_template.yaml) to start one.
In the welcome it is the onboarding's first line: "Use your workplace's setup file".
