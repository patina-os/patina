# The AI agent

patina's agent lives in the command palette. You ask in plain words; it finds the
cause, fixes it, sets things up or writes code. It is off until you turn it on.

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/patina-os/landing/main/assets/kortex-ask-dark.svg">
    <img src="https://raw.githubusercontent.com/patina-os/landing/main/assets/kortex-ask-light.svg" alt="You ask kortex in plain words and the finished job comes back: printer fixed, PhotoCraft installed, Linear connected, a ticket filed, today's to-dos, a quiet fan" width="760">
  </picture>
</p>

<sub>Examples drawn as a diagram, from the [landing page](https://patina-os.github.io/landing/).
A real run: [kortex's README](https://github.com/patina-os/kortex#readme).</sub>

## Turn it on

`patina install` and the installer ask which agent, if any, and where its model runs.
No agent is preselected.

```sh
patina ai                    # which agent this machine has
patina ai on local           # opencode with a model on this machine
patina ai on cloud           # opencode with a cloud provider
patina ai on hermes cloud    # Hermes Agent with a cloud provider
patina ai login              # pick a cloud provider and log in
patina ai off                # turn it off (what was installed stays)
```

The welcome offers it at every login, too.

## Two agents

Both are free software (MIT).

| | [opencode](https://opencode.ai) (default) | [Hermes Agent](https://github.com/NousResearch/hermes-agent) |
|---|---|---|
| Asks before | every change, on the machine and in a service | only what it counts as dangerous |
| Without asking | commands that only look (`ls`, `ps`, `journalctl`) | edits files, deletes a single file, stops a process, installs a Flatpak; a plain `sudo` while your password is cached |
| Memory | per conversation | remembers across conversations |
| Install | from its upstream | its own installer, pinned; ~2 GB with its own Python and Node.js; updates itself (`hermes update`) |

Pick opencode when you can't judge afterwards what an agent did. Expect one to a few
questions per task.

Hermes' approvals are set to manual, so no second model decides what goes through.
Its messaging, memory and scheduler stay as shipped until you run `hermes setup`.

## Where the model runs

**Local (Ollama).** Setup offers the models that fit your memory and recommends one:
Nemotron 3.5 Bolt E4B from 16 GB, Ministral 3 3B below that (Qwen 3.5 4B with
Hermes). A machine with less than 8 GB gets no local model; take a cloud provider.
Memory counts as sold: a 16 GB laptop that reports 15.4 GB counts as 16. The memory
includes the model's context window: Ollama gives opencode 32,768 tokens, and Hermes
asks for 65,536, its least, so with Hermes some models need more.

| Model | Memory from | With Hermes | Download |
|---|---|---|---|
| Nemotron 3.5 Bolt E4B (NVIDIA, made for agents) | 16 GB | 16 GB | 8 GB |
| Ministral 3 3B (Mistral) | 8 GB | 12 GB | 3 GB |
| Qwen 3.5 4B (Alibaba) | 8 GB | 8 GB | 4 GB |
| Ministral 3 8B (Mistral) | 12 GB | 16 GB | 6 GB |
| Qwen 3.5 9B (Alibaba) | 16 GB | 16 GB | 7 GB |
| Ministral 3 14B (Mistral), the one large model | 20 GB | 24 GB | 9 GB |

Ollama runs a model on an NVIDIA or AMD graphics card. Without one, on a laptop's
integrated graphics and on every ARM computer but NVIDIA's, the model runs on the
processor, and an answer takes a minute or more (on a Raspberry Pi, several). The
model question and `patina ai` say so; a cloud provider answers in seconds.

All but Ministral 3 14B are small models: they get commands and facts wrong more often.
Read what they propose. The list lives in `ai.local.models` in
`defaults/settings.yaml`.

Your requests stay on the machine. Around them, opencode fetches its model list from
`models.opencode.ai`, the provider package from npm on its first request, and KRunner
keeps your last queries. Ollama takes a few GB of disk (2.3 GB on ARM, most of it
libraries for NVIDIA cards), and the model as much as its download.

**Cloud.** Pick a provider at the welcome's first step after install, or with
`patina ai login`. The install and first boot ask for no key.

1. Mistral and the other European providers
2. Your own OpenAI-compatible API (a company's, LiteLLM, vLLM, LM Studio): address, key,
   model from its list
3. Big Pickle, OpenCode Zen's free model (opencode only): no account, no key. While it
   is free, your prompts may train it, so ask it nothing private.
4. Anthropic, OpenAI

US providers (Big Pickle, Anthropic, OpenAI): what you ask leaves the EU and falls under
US law. The list says so.

Hermes offers Mistral (OpenAI-compatible API), your own API, Anthropic and OpenAI.

Where keys live, all readable by you only:

| Key | Where |
|---|---|
| opencode's provider | opencode's own login; patina never sees it |
| your own API | `~/.config/patina/ai/` |
| Hermes | `~/.hermes/.env` |

## Using it

| Do | How |
|---|---|
| Ask | **Meta+A**, or type into any search of the command palette (Meta+Space) or the start menu: it ends with "Ask kortex: …" |
| See every step | **Meta+Shift+A**, or "Show every step": the agent's own interface, docked at the right edge, a fifth of the screen |
| Recent conversations | `ai` in the palette; `kortex ›` shows the current one |
| Close the palette | a notification brings the answer back, or asks; Allow once or Deny right there |

While it works, the palette shows one steady line: how long, what it is doing, its last
sentence. Then the answer.

### Each change asks

A question is a row with three parts:

1. What the step does, worked out by kortex from the step itself: "Deletes", "Runs as
   root", "Changes a file"
2. The agent's own explanation (`defaults/agent.md` tells it to explain first)
3. The command, because words can be wrong

Answers: **Allow this once**, **Don't, stop here**, and **Always allow** for a command
that only looks.

### Too many questions?

`patina ai handover on` (or the welcome's AI menu) adds **Allow the rest of this
task**: the later changes of that one request run without asking, and the answer lists
them. Still asking every time: deleting, running as root, installing software,
services (systemctl, timers, cron) and changes in a connected service. Off by default,
because that yes covers steps you have not seen.

### Your own instructions

`defaults/agent.md` tells the agent how this machine is put together. Add your own with
`patina ai prompt` (or "Edit the agent's instructions" in the palette): it opens
`~/.config/patina/agent.md`. Language, length, what to leave alone. Applies from the
next request; patina's own keep coming with updates.

### Root

The agent has no terminal, so it runs root commands with `sudo -A`: a notification asks
for your password, "Enter password" opens a dialog in the theme's colours. Nothing you
type elsewhere lands in it. One password covers every sudo of yours for sudo's quarter
of an hour, in a terminal too (`/etc/sudoers.d/patina-agents`, written with an AI or
agents bundle). Nothing stores the password.

## Services

The agent works with your services through MCP servers. Four presets, off until you
connect one:

| Service | Sign-in |
|---|---|
| Linear, Notion | in the browser |
| GitHub | personal access token |
| Nextcloud | app password; calendar and tasks, notes, files, contacts, through the pinned [nextcloud-mcp-server](https://pypi.org/project/nextcloud-mcp-server/). Address and user come from the Nextcloud client. |

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/patina-os/landing/main/assets/kortex-things-dark.svg">
    <img src="https://raw.githubusercontent.com/patina-os/landing/main/assets/kortex-things-light.svg" alt="kortex works with one thing at a time: your printer, settings and apps on the PC, your Nextcloud, Linear and GitHub online" width="500">
  </picture>
</p>

```sh
patina ai connect               # the presets, and which are on
patina ai connect linear        # sign in through the browser
patina ai connect nextcloud     # asks for address, user and app password
patina ai disconnect linear
```

- **You sign in, not the agent.** Ask it to connect a service and it tells you the
  command. It never sees a token.
- **Changes ask, reads don't.** A filed ticket or a deleted note asks first; tools a
  preset marks as `reads` (`defaults/services.yaml`) don't. A server of your own asks
  for every tool. Hermes asks before no service tool by itself; a hook patina sets
  makes it (`patina ai gate`).
- **Tokens** stay readable by you only: `~/.config/patina/services/` (opencode),
  `~/.hermes/.env` (Hermes).
- **Other MCP servers:** `mcp` in `~/.config/opencode/opencode.json`
  ([opencode's docs](https://opencode.ai/docs/mcp-servers/)), `mcp_servers` in
  `~/.hermes/config.yaml` (`hermes mcp add`), or ask the agent.

## Removing Ollama

`patina ai off` leaves what was installed in place. Ollama takes the most space, and its
installer has no uninstall. Its documented steps:

```sh
sudo systemctl disable --now ollama
sudo rm -rf /etc/systemd/system/ollama.service /usr/local/bin/ollama /usr/local/lib/ollama /usr/share/ollama
sudo userdel ollama
```
