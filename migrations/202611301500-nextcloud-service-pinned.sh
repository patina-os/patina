#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# A connected Nextcloud service runs the server version and apps of its preset: until
# November 2026 it ran nextcloud-mcp-server unpinned with all its apps (130 tools,
# mail and shopping lists among them), and its reads by a pattern that also let a
# shopping list's delete through. The entry's command (opencode) or args (Hermes) take
# the preset's; its address, user and token stay. The install after `patina update`
# writes the new read rules (service_permissions).
set -euo pipefail

# shellcheck source=bin/lib.sh
source "$PATINA_PATH/bin/lib.sh"
services="$PATINA_PATH/defaults/services.yaml"
opencode_file="${XDG_CONFIG_HOME:-$HOME/.config}/opencode/opencode.json"
hermes_file="$HOME/.hermes/config.yaml"

if [[ -f "$opencode_file" ]] && yq eval -e '.mcp.nextcloud' "$opencode_file" > /dev/null 2>&1; then
  want="$(yq eval -o=json -I=0 '.nextcloud.opencode.command' "$services")"
  if [[ "$(yq eval -o=json -I=0 '.mcp.nextcloud.command' "$opencode_file")" != "$want" ]]; then
    cp "$opencode_file" "$opencode_file.bak"
    tmp="$(mktemp)"
    WANT="$want" yq eval -o=json -I=2 '.mcp.nextcloud.command = (strenv(WANT) | from_json)' "$opencode_file" > "$tmp"
    cat "$tmp" > "$opencode_file"
    rm -f "$tmp"
    say "nextcloud: the agent's service runs its pinned server with calendar, contacts, notes, shares and files"
  fi
fi

if [[ -f "$hermes_file" ]] && yq eval -e '.mcp_servers.nextcloud' "$hermes_file" > /dev/null 2>&1; then
  want="$(yq eval -o=json -I=0 '.nextcloud.hermes.args' "$services")"
  if [[ "$(yq eval -o=json -I=0 '.mcp_servers.nextcloud.args' "$hermes_file")" != "$want" ]]; then
    cp "$hermes_file" "$hermes_file.bak"
    WANT="$want" yq eval -i '.mcp_servers.nextcloud.args = (strenv(WANT) | from_json)' "$hermes_file"
    say "nextcloud: Hermes' service runs its pinned server with calendar, contacts, notes, shares and files"
  fi
fi
