#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# The test round's machines: a Debian 13 image with Plasma, patina by Path A and kortex.
set -euo pipefail

usage() {
  cat << USAGE
usage: machine.sh image [--rebuild]   build patina-tr:latest (once; --rebuild anew)
       machine.sh up <name>           start a machine from it, as container tr-<name>
       machine.sh sh <name> [cmd…]    a shell (or a command) as the user patina in it
       machine.sh down <name>         remove it
       machine.sh services [down]     a Nextcloud and a mail server for every machine
       TR_ARCH=arm64 machine.sh …      the same with arm64 machines (qemu-user on x86_64)

Runs on the host with Docker. The image is Path A from the checkouts beside this one:
PATINA_SRC (default: this repository) is copied to ~/.local/share/patina and
KORTEX_SRC (default: ../kortex beside it) is installed over the pinned release; each
\`up\` copies and installs both again, so a round tests the working tree even on an
older image. The agent is opencode with "Your own" API:
TR_API_URL (default https://api.franconia.ai/v1) and TR_API_MODEL (default
"Qwen 3.8 27B"); the key file holds a placeholder, since the session's proxy adds the
real key. Each machine shares the host's network, so the proxy and its CA are used.

services: Nextcloud 31 (container tr-nextcloud, SQLite) at http://127.0.0.1:8081, admin
"admin", password "tr-admin-pass" (users: docker exec -u www-data tr-nextcloud php occ
user:add …), and GreenMail (tr-mail) taking any user and password: SMTP 3025, IMAP
3143, SMTPS 3465, IMAPS 3993. Both are for the test round only, plain HTTP on the
loopback, which the proxy leaves alone.
USAGE
}

here="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"
PATINA_SRC="${PATINA_SRC:-$(cd "$here/../.." && pwd)}"
KORTEX_SRC="${KORTEX_SRC:-$(cd "$PATINA_SRC/.." && pwd)/kortex}"
api_url="${TR_API_URL:-https://api.franconia.ai/v1}"
api_model="${TR_API_MODEL:-Qwen 3.8 27B}"
ca="${TR_CA:-/root/.ccr/ca-bundle.crt}"
# TR_ARCH=arm64 builds and starts arm64 machines (patina-tr-arm64:latest) under
# qemu-user on an x86_64 host: slow, but Path A runs as on an ARM machine.
arch="${TR_ARCH:-amd64}"
case "$arch" in
  amd64) image=patina-tr:latest ;;
  arm64) image=patina-tr-arm64:latest ;;
  *) echo "machine.sh: TR_ARCH is amd64 or arm64" >&2; exit 2 ;;
esac
base="debian:13-$arch"

docker_up() {
  # An arm64 machine on another architecture needs the kernel to hand its programs to
  # qemu-user (Debian's and Ubuntu's qemu-user-static ship the rule), with the flag C,
  # without which sudo, being setuid, does not become root.
  local rule=/proc/sys/fs/binfmt_misc/qemu-aarch64 conf=/usr/lib/binfmt.d/qemu-aarch64.conf
  if [[ "$arch" == arm64 && "$(uname -m)" != aarch64 ]] &&
    ! grep -qs '^flags:.*C' "$rule"; then
    [[ -e /proc/sys/fs/binfmt_misc/register ]] ||
      mount -t binfmt_misc binfmt_misc /proc/sys/fs/binfmt_misc
    [[ -s "$conf" ]] || {
      echo "machine.sh: arm64 needs qemu-user-static (apt-get install qemu-user-static)" >&2
      exit 1
    }
    [[ -e "$rule" ]] && echo -1 > "$rule"
    # The rule's last field holds its flags: P, O and F from the package, then C.
    sed -E 's/:[A-Z]*$/:POCF/' "$conf" > /proc/sys/fs/binfmt_misc/register
  fi
  docker info > /dev/null 2>&1 && return
  (dockerd > /tmp/dockerd.log 2>&1 &)
  for _ in $(seq 30); do docker info > /dev/null 2>&1 && return; sleep 1; done
  echo "machine.sh: dockerd did not start (/tmp/dockerd.log)" >&2
  exit 1
}

run_args() {
  local a=(--network host --privileged -e LANG=C.UTF-8)
  local v
  for v in HTTPS_PROXY HTTP_PROXY https_proxy http_proxy NO_PROXY no_proxy; do
    [[ -n "${!v:-}" ]] && a+=(-e "$v=${!v}")
  done
  # uv (the Nextcloud service's uvx) trusts only its own roots unless told otherwise.
  [[ -s "$ca" ]] && a+=(-v "$ca:/usr/local/share/ca-certificates/session-proxy.crt:ro"
    -e NODE_EXTRA_CA_CERTS=/usr/local/share/ca-certificates/session-proxy.crt -e UV_NATIVE_TLS=1)
  a+=(-v "$PATINA_SRC:/src/patina:ro" -v "$KORTEX_SRC:/src/kortex:ro")
  printf '%s\n' "${a[@]}"
}

build() {
  local args c=tr-build
  mapfile -t args < <(run_args)
  docker rm -f "$c" > /dev/null 2>&1 || true
  # Docker Hub limits anonymous pulls (429); Google's mirror of it serves the same image.
  if ! docker image inspect "$base" > /dev/null 2>&1; then
    if docker pull -q --platform "linux/$arch" debian:13 > /dev/null; then
      docker tag debian:13 "$base"
    else
      docker pull -q --platform "linux/$arch" mirror.gcr.io/library/debian:13 > /dev/null
      docker tag mirror.gcr.io/library/debian:13 "$base"
    fi
  fi
  docker run -d --name "$c" --platform "linux/$arch" "${args[@]}" "$base" sleep infinity > /dev/null
  docker exec -i "$c" bash -euo pipefail << 'IN'
# docker exec starts with umask 0000, which leaves files world-writable: sudo ignores a
# sudoers file that is.
umask 022
update-ca-certificates > /dev/null 2>&1 || true
apt-get update -q
# What patina's desktop workflow starts from, the D-Bus Python kortex's tools need, and
# rsync for copying the checkouts.
DEBIAN_FRONTEND=noninteractive apt-get install -y -q \
  plasma-desktop plasma-workspace kwin-x11 xvfb scrot xdotool dolphin firefox-esr dbus \
  libgl1-mesa-dri libegl-mesa0 git ca-certificates curl sudo python3-dbus python3-gi \
  dbus-x11 rsync procps > /dev/null
useradd --create-home --shell /bin/bash patina
echo 'patina ALL=(ALL) NOPASSWD: ALL' > /etc/sudoers.d/patina
chmod 440 /etc/sudoers.d/patina
mkdir -p /run/dbus
# Path A: the checkout at ~/.local/share/patina, then patina install as the user, with
# opencode on the user's own API (what patina ai login would have written).
sudo -u patina -H bash -euo pipefail << 'USER'
mkdir -p ~/.local/share ~/.local/state/patina ~/.config/patina/ai
rsync -a --exclude .claude /src/patina/ ~/.local/share/patina/
USER
IN
  # yq comes with the install, so the endpoint file is written plainly (two strings).
  docker exec -u patina -e HOME=/home/patina "$c" bash -c "umask 077
    printf 'url: \"%s\"\nmodel: \"%s\"\n' '$api_url' '$api_model' > ~/.local/state/patina/ai-endpoint.yaml
    printf 'placeholder-the-proxy-adds-the-key\n' > ~/.config/patina/ai/custom.key
    chmod 600 ~/.config/patina/ai/custom.key"
  docker exec "$c" bash -c 'pgrep dbus-daemon > /dev/null || { rm -f /run/dbus/pid; dbus-daemon --system --fork; }'
  docker exec -u patina -w /home/patina/.local/share/patina \
    -e HOME=/home/patina -e PATINA_AI=cloud -e PATINA_AI_AGENT=opencode -e PATINA_AI_PROVIDER=custom \
    "$c" bash -c 'umask 022; exec bin/patina install --unattended --bundles desktop'
  # kortex from the working tree over the pinned release.
  docker exec -u patina -e HOME=/home/patina "$c" bash -c \
    'umask 022; rm -rf ~/kortex-src && cp -r /src/kortex ~/kortex-src && cd ~/kortex-src && ./install.sh'
  docker commit "$c" "$image" > /dev/null
  docker rm -f "$c" > /dev/null
  echo "machine.sh: $image built"
}

services() {
  docker rm -f tr-nextcloud tr-mail > /dev/null 2>&1 || true
  [[ "${1:-}" == down ]] && return
  docker run -d --name tr-nextcloud -p 127.0.0.1:8081:80 \
    -e SQLITE_DATABASE=nextcloud -e NEXTCLOUD_ADMIN_USER=admin \
    -e NEXTCLOUD_ADMIN_PASSWORD=tr-admin-pass \
    -e NEXTCLOUD_TRUSTED_DOMAINS='localhost 127.0.0.1' nextcloud:31-apache > /dev/null
  docker run -d --name tr-mail -p 127.0.0.1:3025:3025 -p 127.0.0.1:3143:3143 \
    -p 127.0.0.1:3465:3465 -p 127.0.0.1:3993:3993 greenmail/standalone:2.1.3 > /dev/null
  for _ in $(seq 120); do
    # The login page answers once the installation is done; the host may lack the Go yq.
    [[ "$(curl -s -o /dev/null -m 5 -w '%{http_code}' http://127.0.0.1:8081/login)" == 200 ]] && break
    sleep 2
  done
  echo "machine.sh: Nextcloud at http://127.0.0.1:8081, mail at 127.0.0.1:3025/3143"
}

cmd="${1:-}"
case "$cmd" in
  services)
    docker_up
    services "${2:-}"
    ;;
  image)
    docker_up
    if [[ "${2:-}" == --rebuild ]] || ! docker image inspect "$image" > /dev/null 2>&1; then
      build
    else
      echo "machine.sh: $image exists (--rebuild to build it anew)"
    fi
    ;;
  up)
    [[ -n "${2:-}" ]] || { usage; exit 2; }
    docker_up
    mapfile -t args < <(run_args)
    docker rm -f "tr-$2" > /dev/null 2>&1 || true
    docker run -d --name "tr-$2" --hostname "tr-$2" --platform "linux/$arch" "${args[@]}" "$image" sleep infinity > /dev/null
    docker exec "tr-$2" bash -c 'umask 022; update-ca-certificates > /dev/null 2>&1; mkdir -p /run/dbus; rm -f /run/dbus/pid; dbus-daemon --system --fork'
    # sudo looks the machine's name up at each run; with the host's network /etc/hosts lacks it.
    docker exec "tr-$2" sh -c "grep -qw 'tr-$2' /etc/hosts || echo '127.0.1.1 tr-$2' >> /etc/hosts"
    # The README's last step of Path A, by hand: patina on PATH.
    docker exec -u patina "tr-$2" ln -sf /home/patina/.local/share/patina/bin/patina /home/patina/.local/bin/patina
    # The image may be days older than the working trees: they are copied in again and
    # installed over it, with today's model, so a round tests what it reads.
    docker exec -u patina -e HOME=/home/patina -e USER=patina "tr-$2" bash -c "umask 022
      rsync -a --delete --exclude .claude /src/patina/ ~/.local/share/patina/
      printf 'url: \"%s\"\nmodel: \"%s\"\n' '$api_url' '$api_model' > ~/.local/state/patina/ai-endpoint.yaml
      cd ~/.local/share/patina && bin/patina install --unattended > /tmp/tr-install.log 2>&1 ||
        { echo 'machine.sh: patina install failed, /tmp/tr-install.log' >&2; exit 1; }
      rm -rf ~/kortex-src && cp -r /src/kortex ~/kortex-src && cd ~/kortex-src && ./install.sh > /tmp/tr-kortex.log 2>&1"
    echo "machine.sh: tr-$2 up, with the working trees installed"
    ;;
  sh)
    [[ -n "${2:-}" ]] || { usage; exit 2; }
    name="$2"
    shift 2
    if (($#)); then
      docker exec -i -u patina -w /home/patina -e HOME=/home/patina -e USER=patina \
        -e PATH=/home/patina/.local/bin:/usr/local/bin:/usr/bin:/bin "tr-$name" bash -lc "umask 022; export PATH=\"\$HOME/.local/bin:\$PATH\"; $*"
    else
      docker exec -it -u patina -w /home/patina -e HOME=/home/patina -e USER=patina "tr-$name" bash -lc 'umask 022; exec bash -l'
    fi
    ;;
  down)
    [[ -n "${2:-}" ]] || { usage; exit 2; }
    docker rm -f "tr-$2" > /dev/null 2>&1 || true
    ;;
  *) usage; [[ "$cmd" == -h || "$cmd" == --help ]] ;;
esac
