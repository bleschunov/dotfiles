#!/bin/bash
# System settings that need sudo. Asks for a password only when something differs.
set -euo pipefail

FW=/usr/libexec/ApplicationFirewall/socketfilterfw
if ! "$FW" --getglobalstate | grep -q enabled; then
  echo "Turning on the firewall (needs sudo)..."
  sudo "$FW" --setglobalstate on
fi

# On the charger: never sleep on idle (long downloads). On battery: unchanged.
if [ "$(pmset -g custom | awk '/^AC Power/{ac=1} ac && $1=="sleep"{print $2; exit}')" != "0" ]; then
  echo "Disabling idle sleep on AC power (needs sudo)..."
  sudo pmset -c sleep 0
fi
