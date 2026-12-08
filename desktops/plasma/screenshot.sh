#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# The finished desktop as pictures: a Plasma X11 session on a virtual framebuffer (Xvfb,
# software OpenGL), the theme applied inside it, then the desktop with kitty split in two
# (the greeting and btop), patina's welcome as a first login opens it, when asked the
# command palette with the agent's answer on the empty desktop, and the start menu in the
# theme's light mode. No GPU and no login needed. The source of the desktop images in
# docs/screenshots/.
set -euo pipefail

usage() {
  cat << USAGE
usage: screenshot.sh <dir>

Run as the user the layer is installed for (patina install), on a machine or in a
container with Plasma: Xvfb, startplasma-x11, scrot, xdotool, kitty, fastfetch, btop,
dbus-run-session and dbus-send. No display or login is needed. Writes into <dir>:
  desktop.png          kitty split in two, the greeting in the user's shell beside btop
  welcome.png          patina's welcome beside btop, as a first login opens it
  command-palette.png  KRunner on the agent's answer to PATINA_SHOT_ASK, through
                       kortex, on the empty desktop; only when PATINA_SHOT_ASK is set
                       and kortex installed
  agent-panel.png      the panel docked at the screen's right edge on that
                       conversation, as Show every step opens it; with it
  start-menu.png       the start menu, open as Meta opens it, in the light mode (the
                       mode the desktop had is set again afterwards)
Environment:
  PATINA_SHOT_ASK      a request for the agent, as typed into the palette Meta+A opens
                       (default none)
  PATINA_SHOT_SIZE     the virtual screen, WIDTHxHEIGHT (default 1920x1080)
  PATINA_SHOT_SETTLE   seconds for the shell, then the terminal, to be drawn (default 25)
  PATINA_SHOT_WAIT     seconds to wait for plasmashell, then for the agent (default 240)
The session's output lands in <dir>/session.log. It fails when a grab shows the lock
screen, or when the theme could not be applied in the session (a failed patina theme
set or theme mode, a script error in the log). The screen locker's timeout is off while
it runs; it and patina's welcome are set back as they were.
USAGE
}

here="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"
PATINA_PATH="${PATINA_PATH:-$(cd "$here/../.." && pwd)}"
export PATINA_PATH
settle="${PATINA_SHOT_SETTLE:-25}"
wait_s="${PATINA_SHOT_WAIT:-240}"
kortex=io.github.patina_os.kortex

# Is a name owned on the session bus? plasmashell owns org.kde.plasmashell once it runs.
on_bus() {
  dbus-send --session --print-reply --dest=org.freedesktop.DBus /org/freedesktop/DBus \
    org.freedesktop.DBus.NameHasOwner "string:$1" 2> /dev/null | grep -q 'boolean true'
}

# One grab of the whole screen into <dir>/<name>.png; it fails when the lock screen
# (kscreenlocker_greet) covers the desktop.
grab() {
  scrot --overwrite "$1/$2.png"
  [[ -s "$1/$2.png" ]] || { echo "screenshot: scrot wrote nothing to $1/$2.png" >&2; return 1; }
  if pgrep -u "$(id -u)" -x kscreenlocker_greet > /dev/null; then
    echo "screenshot: the lock screen covers $1/$2.png" >&2
    return 1
  fi
  echo "screenshot: written to $1/$2.png"
}

# What the session changes for the pictures and sets back at its end: patina's welcome,
# which a login opens and which would cover the desktop, and the screen locker, whose
# timeout locked the screen of a run longer than five minutes.
welcome_off="${XDG_STATE_HOME:-$HOME/.local/state}/patina/welcome-off"
welcome_was_off=0
autolock=""
set_back() {
  if [[ $welcome_was_off -eq 0 ]]; then
    rm -f "$welcome_off"
  fi
  if [[ -z "$autolock" ]]; then
    kwriteconfig6 --file kscreenlockerrc --group Daemon --key Autolock --delete
  else
    kwriteconfig6 --file kscreenlockerrc --group Daemon --key Autolock "$autolock"
  fi
}

# The half that runs under the session bus: it starts the Plasma X11 session on the
# framebuffer DISPLAY already names, applies the theme and takes the pictures. The
# environment is the one a Plasma login sets, so the renderer sees a session
# (XDG_CURRENT_DESKTOP, the bus) and Qt draws on X.
session() {
  local dir="$1" waited=0 theme session_pid split kitty_pid welcome_pid mode dirs width height
  local off="$welcome_off" failed=0
  export XDG_SESSION_TYPE=x11 XDG_CURRENT_DESKTOP=KDE KDE_FULL_SESSION=true \
    KDE_SESSION_VERSION=6 DESKTOP_SESSION=plasmax11 QT_QPA_PLATFORM=xcb
  # The data directories a login gets from flatpak's environment generator, so the apps
  # from Flathub (Element) are in the start menu, as on a desktop.
  dirs="$(flatpak --print-updated-env 2> /dev/null | sed -n 's/^XDG_DATA_DIRS=//p' || true)"
  [[ -z "$dirs" ]] || export XDG_DATA_DIRS="$dirs"
  # patina's welcome, which a login opens beside btop (bin/patina-welcome), would cover
  # the desktop: it is turned off for this session, as its "Don't open at login" does,
  # and on again only for its own picture. The screen locker locks no screen meanwhile.
  # Both are set back at the end (set_back).
  [[ ! -e "$off" ]] || welcome_was_off=1
  autolock="$(kreadconfig6 --file kscreenlockerrc --group Daemon --key Autolock)"
  trap 'set_back; jobs -p | xargs -r kill 2> /dev/null || true' EXIT
  mkdir -p "${off%/*}"
  date -u +%FT%TZ > "$off"
  kwriteconfig6 --file kscreenlockerrc --group Daemon --key Autolock false
  startplasma-x11 &
  session_pid=$!
  until on_bus org.kde.plasmashell; do
    if ! kill -0 "$session_pid" 2> /dev/null; then
      echo "screenshot: the Plasma session exited before it came up; see the log" >&2
      return 1
    fi
    if (( waited >= wait_s )); then
      echo "screenshot: plasmashell did not come up within ${wait_s}s" >&2
      return 1
    fi
    sleep 5
    waited=$((waited + 5))
  done
  echo "screenshot: plasmashell up after ${waited}s"
  # The pointer rests where Xvfb puts it, in the middle of the screen, which is where
  # the start menu's search field and the command palette open: its tooltip (Ctrl+F)
  # and hover would be in the pictures. It goes to the right of the middle, over the
  # empty desktop, away from the screen's edges and corners KWin acts on.
  read -r width height < <(xdotool getdisplaygeometry)
  xdotool mousemove $((width * 7 / 8)) $((height / 3))
  sleep "$settle"
  # The theme once more, now inside a session: the live reload through the plasma-apply
  # tools, and the window rule that needs a screen (desktops/plasma/README.md).
  # With --layout, as the first install runs it, so the start menu shows patina's
  # favourites in place of the ones Plasma gave the session.
  theme="$("$PATINA_PATH/bin/patina" theme current)"
  "$PATINA_PATH/bin/patina" theme set "$theme" --layout ||
    { echo "screenshot: patina theme set failed in the session" >&2; failed=1; }
  sleep 5
  # KDE's Welcome Center stays off (kded5rc, apply.sh); one a Plasma opened all the
  # same would show through the windows.
  if pkill -u "$(id -u)" -x plasma-welcome; then
    echo "screenshot: KDE's Welcome Center opened although patina turns it off" >&2
  fi

  # One kitty window split in two: the user's shell with its greeting on the left, as a
  # new kitty window opens it (desktops/terminal), btop on the right, its graphs
  # refreshed four times a second so they fill before the grab.
  split="$(mktemp)"
  printf '%s\n' 'layout splits' 'launch' \
    'launch --location=vsplit --bias=58 btop --update 250' > "$split"
  kitty --session "$split" &
  kitty_pid=$!
  sleep "$settle"
  grab "$dir" desktop
  rm -f "$split"
  kill "$kitty_pid" 2> /dev/null || true
  sleep 2

  # patina's welcome as a first login opens it (its autostart entry runs patina welcome
  # --login): kitty split in two, the welcome on its first question beside btop. It is
  # on for this picture, so its menu offers "Don't open at login" as at a first login,
  # and off again afterwards. The login has passed, so nothing else opens it.
  rm -f "$off"
  "$PATINA_PATH/bin/patina" welcome --login &
  welcome_pid=$!
  sleep "$settle"
  grab "$dir" welcome
  kill "$welcome_pid" 2> /dev/null || true
  date -u +%FT%TZ > "$off"
  sleep 2

  if [[ -n "${PATINA_SHOT_ASK:-}" ]]; then
    # The command palette on the empty desktop. What Enter on kortex's "Ask kortex"
    # match does: kortex sends the request to the agent and opens KRunner on the
    # conversation (kortex ›), which it keeps current itself. The match's id is "ask",
    # the unit separator and the request.
    dbus-send --session --print-reply --reply-timeout=60000 --dest="$kortex" /runner \
      org.kde.krunner1.Run "string:ask"$'\x1f'"$PATINA_SHOT_ASK" string: > /dev/null
    # Done once kortex, which D-Bus started with this session's output, logs that the
    # agent asks first (the demo model asks to run a command), that it answered or
    # stopped, or the wait is over. Nothing here asks kortex or KRunner for the
    # conversation: KRunner shows what kortex's own refresh brought it, as on a desktop.
    waited=0
    until grep -Eq '^kortex: .*( asks first| answered after | stopped after | did not get the request)' "$dir/session.log"; do
      if (( waited >= wait_s )); then
        echo "screenshot: the agent neither asked nor answered within ${wait_s}s; the conversation as it stands" >&2
        failed=1
        break
      fi
      sleep 2
      waited=$((waited + 2))
    done
    sleep 5
    grab "$dir" command-palette
    # kortex logs it once KRunner asked again for the news kortex showed it: without it
    # the palette stood still on a real desktop, as "Thinking…" did on the first one.
    if ! grep -q '^kortex: KRunner asked again' "$dir/session.log"; then
      echo "screenshot: KRunner never asked kortex again; the command palette does not follow the conversation" >&2
      return 1
    fi
    pkill -u "$(id -u)" -x krunner || true
    sleep 2
    # The panel, docked at the screen's right edge on the same conversation: what the
    # palette's Show every step opens (its match id "steps").
    dbus-send --session --print-reply --reply-timeout=30000 --dest="$kortex" /runner \
      org.kde.krunner1.Run "string:steps" string: > /dev/null || true
    sleep 10
    grab "$dir" agent-panel
    pkill -u "$(id -u)" -f "class $kortex" || true
    sleep 2
  fi

  # The start menu in the light mode, opened as Meta opens it; then the mode the desktop
  # had, so a run on a real desktop leaves it as it was.
  mode="$("$PATINA_PATH/bin/patina" theme mode)"
  "$PATINA_PATH/bin/patina" theme mode light ||
    { echo "screenshot: patina theme mode light failed in the session" >&2; failed=1; }
  sleep "$settle"
  dbus-send --session --type=method_call --dest=org.kde.plasmashell /PlasmaShell \
    org.kde.PlasmaShell.activateLauncherMenu
  sleep 5
  grab "$dir" start-menu
  dbus-send --session --type=method_call --dest=org.kde.plasmashell /PlasmaShell \
    org.kde.PlasmaShell.activateLauncherMenu
  "$PATINA_PATH/bin/patina" theme mode "$mode" ||
    { echo "screenshot: patina theme mode $mode failed in the session" >&2; failed=1; }
  # A script error of the renderer that did not stop it (a part that runs in a
  # subshell) shows only in the log, as bash's "<script>: line <n>: …".
  if grep -E '/(desktops/[a-z]+/apply\.sh|bin/patina-[a-z]+|bin/lib\.sh): line [0-9]+: ' "$dir/session.log" >&2; then
    echo "screenshot: the theme's scripts reported errors in the session (above)" >&2
    failed=1
  fi
  return "$failed"
}

if [[ "${1:-}" == --session ]]; then
  # The session and the terminal end with this half; it ends after the grabs.
  trap 'jobs -p | xargs -r kill 2> /dev/null || true' EXIT
  session "$2"
  exit
fi

[[ $# -eq 1 && "$1" != -* ]] || { usage >&2; exit 64; }
mkdir -p "$1"
dir="$(readlink -f "$1")"
size="${PATINA_SHOT_SIZE:-1920x1080}"
[[ "$size" =~ ^([0-9]+)x([0-9]+)$ ]] || { echo "screenshot: PATINA_SHOT_SIZE is not WIDTHxHEIGHT: $size" >&2; exit 64; }
width="${BASH_REMATCH[1]}"
height="${BASH_REMATCH[2]}"
for tool in Xvfb startplasma-x11 scrot xdotool kitty fastfetch btop dbus-run-session dbus-send kwriteconfig6; do
  command -v "$tool" > /dev/null || { echo "screenshot: $tool missing" >&2; exit 69; }
done
if [[ -n "${PATINA_SHOT_ASK:-}" && ! -f "${XDG_DATA_HOME:-$HOME/.local/share}/krunner/dbusplugins/kortex.desktop" ]]; then
  echo "screenshot: PATINA_SHOT_ASK is set but kortex is not installed (an AI bundle)" >&2
  exit 69
fi
# A runtime directory of this user's own; a login gives one, a container does not.
if [[ -z "${XDG_RUNTIME_DIR:-}" || ! -w "${XDG_RUNTIME_DIR:-}" ]]; then
  XDG_RUNTIME_DIR="$(mktemp -d)"
  export XDG_RUNTIME_DIR
fi
# Software OpenGL (Mesa's llvmpipe), so KWin composites without a GPU.
export LIBGL_ALWAYS_SOFTWARE=1 GALLIUM_DRIVER=llvmpipe
# Qt wants a UTF-8 locale and warns at every start of one of its tools without one; a
# container sets none (C). A machine's own UTF-8 locale stays.
[[ "$(locale charmap 2> /dev/null)" == UTF-8 ]] || export LANG=C.UTF-8
rm -f "$dir/start-menu.png" "$dir/desktop.png" "$dir/welcome.png" "$dir/command-palette.png" "$dir/agent-panel.png"
log="$dir/session.log"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

# The framebuffer: Xvfb writes the display number it chose to the descriptor once it is
# ready to accept connections, so there is no need to poll for it or to guess a free one.
Xvfb -displayfd 3 -screen 0 "${width}x${height}x24" +extension GLX +extension RANDR \
  -nolisten tcp 3> "$work/display" > "$log" 2>&1 &
xvfb_pid=$!
trap 'kill "$xvfb_pid" 2> /dev/null || true; rm -rf "$work"' EXIT
display=""
for _ in $(seq 1 100); do
  display="$(cat "$work/display" 2> /dev/null)"
  [[ -n "$display" ]] && break
  if ! kill -0 "$xvfb_pid" 2> /dev/null; then
    echo "screenshot: Xvfb exited before it was ready; the end of $log:" >&2
    tail -n 40 "$log" >&2
    exit 1
  fi
  sleep 1
done
[[ -n "$display" ]] || { echo "screenshot: Xvfb gave no display within 100s; see $log" >&2; exit 1; }
export DISPLAY=":$display"
echo "screenshot: a Plasma X11 session on a ${width}x${height} framebuffer (display $DISPLAY); log in $log"

# A session bus, then the session half above under it; its output joins the log.
status=0
dbus-run-session -- "$here/screenshot.sh" --session "$dir" >> "$log" 2>&1 || status=$?
if (( status == 0 )); then
  ls "$dir"/*.png
else
  echo "screenshot: failed (exit $status); the end of $log:" >&2
  tail -n 60 "$log" >&2
  exit 1
fi
