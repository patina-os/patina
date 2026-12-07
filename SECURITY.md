# Security policy

## Report a vulnerability

Please report it privately, through GitHub's
[private vulnerability reporting](https://github.com/patina-os/patina/security/advisories/new)
(the repository's Security tab, "Report a vulnerability"). Do not open a public issue
or discussion for it.

Say what is affected, how to reproduce it, and which version you saw it in
(`patina version`). patina has one maintainer: expect an answer within a week, and a
fix, or a plan for one, as soon as the cause is clear. You will be credited in the
advisory and the changelog unless you would rather not be.

## What is in scope

What patina itself writes and runs:

- the scripts in `bin/`, `desktops/`, `devices/` and `migrations/`, and the live image
  and installer configuration in `iso/`
- the system files patina installs, such as `/etc/sudoers.d/patina-agents` (one sudo
  password for the AI agent's commands) and the agent's password dialog
- how patina keeps secrets: the tokens of the AI agent's services, which `patina ai
  connect` stores in a file only the user can read
- the checks on what patina takes from outside: a workplace's legend
  (`patina legend`), a theme installed from a git address
  (`patina theme install`), the AI agent's permission rules

kortex, the command palette's runner, lives in
[patina-os/kortex](https://github.com/patina-os/kortex); report a vulnerability in it
there, the same way.

## What is not

Every package patina installs comes from Debian's archive, Flathub or its upstream.
A vulnerability in one of them belongs to that project:
[Debian's security team](https://www.debian.org/security/) for Debian's packages, the
app's own project for a Flatpak or an upstream installer. `patina update` and Debian's
own updates bring their fixes.

## Supported versions

The latest release and `main`. patina updates in place (`patina update`), so a fix
reaches older installs through an update, not through a backport.
