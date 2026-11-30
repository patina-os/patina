#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Render a theme into the terminal and the tools that run in it, for every desktop:
# kitty, the fastfetch greeting, btop, neovim, bat and fzf. `apply.sh <theme-dir>`.
set -euo pipefail

here="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"
PATINA_PATH="${PATINA_PATH:-$(cd "$here/../.." && pwd)}"
theme_dir="${1:?usage: apply.sh <theme-dir>}"
theme_yaml="$theme_dir/theme.yaml"
[[ -f "$theme_yaml" ]] || { echo "terminal: no theme.yaml in $theme_dir" >&2; exit 1; }
templates="$here/templates"

config="${XDG_CONFIG_HOME:-$HOME/.config}"
changes=0

# shellcheck source=bin/lib.sh
source "$PATINA_PATH/bin/lib.sh"
say() { printf 'patina: terminal: %s\n' "$*"; }
warn() { printf 'patina: terminal: %s\n' "$*" >&2; }
changed() { changes=$((changes + 1)); }

mode="$(current_mode)"
theme_vars "$theme_yaml" "$PATINA_PATH/defaults/settings.yaml" "$mode"
tpl[STATE_HOME]="$PATINA_STATE"
tpl[ACCENT_SGR]="38;2;${tpl[ACCENT_RGB]//,/;}"   # the accent as an ANSI colour, for fastfetch
theme="${tpl[THEME]}"

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

# Write a user's configuration file only while its first line is ours, so a user who
# removes that line keeps their own: ours <template> <dest>.
ours() {
  if [[ ! -e "$2" || "$(head -n 1 "$2")" == *"patina:"* ]]; then
    render "$1" "$tmp/ours"
    put "$tmp/ours" "$2"
  fi
}

# kitty: the palette as its sixteen colours plus the base16 extras (16 to 21), so every
# tool that draws with the terminal's colours follows the theme. The include line is
# added once, above whatever the user keeps in kitty.conf; a header of patina's and an
# include put out of use further down give way to it, so they are not there twice.
before=$changes
render "$templates/kitty.conf" "$tmp/kitty.conf"
put "$tmp/kitty.conf" "$config/kitty/patina.conf"
kitty_changed=$((changes - before))
header='# patina: the theme and fonts; keep your own settings below this line.'
if ! grep -qxF 'include patina.conf' "$config/kitty/kitty.conf" 2> /dev/null; then
  say "kitty.conf: adding the include line"
  mkdir -p "$config/kitty"
  {
    printf '%s\ninclude patina.conf\n' "$header"
    if [[ -f "$config/kitty/kitty.conf" ]]; then
      awk -v h="$header" '$0 != h && $0 !~ /^#[[:space:]]*include[[:space:]]+patina\.conf[[:space:]]*$/' \
        "$config/kitty/kitty.conf"
    fi
  } > "$tmp/kitty.conf.new"
  mv "$tmp/kitty.conf.new" "$config/kitty/kitty.conf"
  changed
fi

# kitty's window icon, which it reads from kitty.app.png in its configuration directory
# and which X11 title bars show: the terminal glyph of the theme's icon theme in the
# text colour, as the desktop draws every other app's, in place of kitty's coloured cat.
# A kitty.app.png of the user's own (not the copy in the state directory) stays.
icon="$config/kitty/kitty.app.png"
glyph="/usr/share/icons/${tpl[ICONS]}/32x32/symbolic/apps/utilities-terminal-symbolic.svg"
if [[ -e "$icon" ]] && ! cmp -s "$icon" "$PATINA_STATE/kitty.app.png"; then
  say "kitty: keeping your own window icon, $icon"
elif [[ -f "$glyph" ]] && command -v rsvg-convert > /dev/null; then
  sed "s/#[0-9a-fA-F]\{6\}\b/${tpl[BASE05]}/g" "$glyph" > "$tmp/kitty-icon.svg"
  rsvg-convert --width 128 --height 128 --output "$tmp/kitty.app.png" "$tmp/kitty-icon.svg"
  put "$tmp/kitty.app.png" "$icon"
  cmp -s "$icon" "$PATINA_STATE/kitty.app.png" || install -D -m 0644 "$icon" "$PATINA_STATE/kitty.app.png"
elif [[ -e "$icon" ]]; then
  say "removing $icon (${tpl[ICONS]} has no terminal glyph)"
  rm -f "$icon" "$PATINA_STATE/kitty.app.png"
  changed
fi

# The agent's quieter kitty profile, only with an AI bundle (ai-local, ai-cloud,
# hermes-local, hermes-cloud) or the agents bundle installed; the desktop binds the
# `agent` action to it.
if [[ " ${PATINA_BUNDLES:-} " =~ \ (agents|ai-local|ai-cloud|hermes-local|hermes-cloud)\  ]]; then
  render "$templates/kitty-agent.conf" "$tmp/kitty-agent.conf"
  put "$tmp/kitty-agent.conf" "$config/kitty/patina-agent.conf"
elif [[ -e "$config/kitty/patina-agent.conf" ]]; then
  say "removing $config/kitty/patina-agent.conf (no AI or agents bundle is installed)"
  rm -f "$config/kitty/patina-agent.conf"
  changed
fi

# fastfetch greets a new terminal with the mark: a coloured copy of branding/logo.txt
# (the file itself stays plain) and a configuration that points at it.
print_logo always "${tpl[VARIANT]}" > "$tmp/logo.txt"
put "$tmp/logo.txt" "$PATINA_STATE/logo.txt"
ours "$templates/fastfetch.jsonc" "$config/fastfetch/config.jsonc"
# Which runs in every new terminal: in bash, Debian's shell and the login shell, a block
# (templates/bashrc) with the greeting in kitty, starship's prompt and zoxide, added once
# at the end of ~/.bashrc and kept current while its start and end lines stay; in fish,
# a file of its own conf.d, which also turns on atuin (its bash part needs bash-preexec,
# which Debian does not ship). The state directory records that the block was added, so
# a user who deletes it, or the fish file's first line, keeps them out. The two lines
# of the greeting the block replaced give way to it.
bashrc="$HOME/.bashrc"
added="$PATINA_STATE/bashrc-added"
if { grep -q '^# patina: start' "$bashrc" && grep -qxF '# patina: end' "$bashrc"; } 2> /dev/null ||
    grep -q '^# patina: fastfetch greets' "$bashrc" 2> /dev/null; then
  awk -v block="$templates/bashrc" '
    function put_block(  l) { while ((getline l < block) > 0) print l; close(block) }
    skip == 2 { skip = 0; next }
    skip == 1 { if ($0 == "# patina: end") skip = 0; next }
    /^# patina: start/ { put_block(); skip = 1; next }
    /^# patina: fastfetch greets/ { put_block(); skip = 2; next }
    { print }' "$bashrc" > "$tmp/bashrc"
  if ! cmp -s "$tmp/bashrc" "$bashrc"; then
    say ".bashrc: the greeting, starship and zoxide as patina has them now"
    cat "$tmp/bashrc" > "$bashrc"   # in place: a .bashrc that is a link stays one
    changed
  fi
  [[ -e "$added" ]] || { mkdir -p "$PATINA_STATE"; date -u +%FT%TZ > "$added"; }
elif [[ ! -e "$added" ]]; then
  say ".bashrc: adding the greeting in kitty, starship and zoxide"
  { printf '\n'; cat "$templates/bashrc"; } >> "$bashrc"
  mkdir -p "$PATINA_STATE"
  date -u +%FT%TZ > "$added"
  changed
fi
ours "$templates/greeting.fish" "$config/fish/conf.d/patina-greeting.fish"

# btop: a theme file from the palette, made btop's colour theme unless the user picked
# another one. btop rewrites btop.conf itself and keeps the key; a btop.conf that does
# not exist yet gets just this key, and btop adds its defaults on the first exit.
btop_theme="$config/btop/themes/patina-$theme.theme"
render "$templates/btop.theme" "$tmp/btop.theme"
put "$tmp/btop.theme" "$btop_theme"
drop_other_themes "$config/btop/themes/patina-*.theme" "$btop_theme"
btop_conf="$config/btop/btop.conf"
btop_now="$(sed -n 's/^color_theme *= *"\(.*\)"$/\1/p' "$btop_conf" 2> /dev/null || true)"
case "$btop_now" in
  "$btop_theme") ;;
  "" | Default | */btop/themes/patina-*.theme)
    if grep -q '^color_theme *=' "$btop_conf" 2> /dev/null; then
      sed "s|^color_theme *=.*|color_theme = \"$btop_theme\"|" "$btop_conf" > "$tmp/btop.conf"
    else
      { cat "$btop_conf" 2> /dev/null || true; printf 'color_theme = "%s"\n' "$btop_theme"; } > "$tmp/btop.conf"
    fi
    put "$tmp/btop.conf" "$btop_conf"
    ;;
  *) say "btop: keeping your colour theme ($btop_now)" ;;
esac

# neovim: a colour scheme from the palette, and a plugin file that turns it on when the
# user's own configuration chose none.
render "$templates/nvim-colors.lua" "$tmp/nvim-colors.lua"
put "$tmp/nvim-colors.lua" "$config/nvim/colors/patina-$theme.lua"
drop_other_themes "$config/nvim/colors/patina-*.lua" "$config/nvim/colors/patina-$theme."
ours "$templates/nvim-plugin.lua" "$config/nvim/plugin/patina.lua"

# bat, git-delta and fzf draw with the terminal's colours, so they follow every theme
# without a file per theme: bat through its own configuration, delta (which reads
# BAT_THEME) and fzf through the session's environment, read by systemd at login.
ours "$templates/bat-config" "$config/bat/config"
ours "$templates/starship.toml" "$config/starship.toml"
ours "$templates/environment.conf" "$config/environment.d/60-patina.conf"

# git shows its diffs through delta, which the desktop bundle installs: set only while
# the user's git configuration names no pager of its own, in ~/.config/git/config
# unless they keep a ~/.gitconfig, where git config --global then writes.
if command -v delta > /dev/null && command -v git > /dev/null &&
  [[ -z "$(git config --global core.pager 2> /dev/null)" ]]; then
  [[ -f "$HOME/.gitconfig" ]] || { mkdir -p "$config/git" && touch "$config/git/config"; }
  git config --global core.pager delta
  git config --global interactive.diffFilter "delta --color-only"
  git config --global delta.navigate true
  say "git: diffs through delta"
  changed
fi

# The open kitty windows read their configuration again on SIGUSR1, so the one the
# theme or the mode was switched in takes the new colours at once.
if [[ $kitty_changed -gt 0 ]] && pkill -USR1 -u "$(id -u)" -x kitty 2> /dev/null; then
  say "kitty: the open windows take the new colours"
fi
if [[ $changes -eq 0 ]]; then
  say "nothing to do"
else
  say "$changes change(s); a running btop or neovim picks the theme up at its next start"
fi
