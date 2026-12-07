# Contributing to patina

Thank you for helping. patina has one maintainer with a few hours a week, so the
contributions that help most are the ones that need little back and forth.

## What helps most

1. **A test report.** Install patina on a machine or a VM, follow
   [docs/vm-run.md](docs/vm-run.md) (or [docs/x-elite-run.md](docs/x-elite-run.md) on a
   Snapdragon X Elite laptop), and open a
   [test report](https://github.com/patina-os/patina/issues/new?template=test-report.yml)
   with what passed and what did not. A report from hardware nobody has tried yet is
   worth more than any patch, and a row in [docs/hardware.md](docs/hardware.md) with it.
2. **A theme pack.** Copy `themes/_template/`, fill in the palette and wallpapers you may
   redistribute, and open a pull request; [themes/README.md](themes/README.md) has the
   format.
3. **A fix.** For a small fix, open the pull request directly. For anything larger, open
   an issue or a [discussion](https://github.com/patina-os/patina/discussions) first, so
   that nobody builds something that does not fit.

Questions and ideas go to Discussions; bugs go to issues; vulnerabilities go to
[SECURITY.md](SECURITY.md), never to a public issue.

## Before a pull request

- Read [CLAUDE.md](CLAUDE.md). Despite its name it is the rulebook for every
  contributor: the decisions already made, the principles, and what patina never does
  (no own packages, no own repository, data over code, bash only).
- Run the checks CI runs: `shellcheck` on every script you changed, `yamllint .`,
  `yq eval '.'` on changed YAML (the Go `yq`, not Debian's), and `bin/patina help`.
- Add a line to `CHANGELOG.md` under Unreleased for anything a user would notice.
- Write commit messages with an imperative subject under 72 characters and a body that
  says why.

## AI-assisted contributions

patina itself is co-authored by an AI (the README's "How patina is made"), so these
are welcome on the same terms: say so in the pull request, and make sure you have read,
run and understood every line you submit.

## Licence

By contributing you agree that your contribution is licensed under
GPL-3.0-or-later, like the rest of the repository. Theme artwork may carry its own
licence, declared as `artwork_license` in the theme's `theme.yaml`.
