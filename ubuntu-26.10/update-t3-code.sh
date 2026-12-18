#!/usr/bin/env bash
set -euo pipefail
LATEST=$(curl -s https://api.github.com/repos/pingdotgg/t3code/releases/latest | grep -Po '"tag_name": "v\K[^"]+')
CURRENT=$(dpkg-query -W -f='${Version}' t3code 2>/dev/null || echo none)
if [ "$LATEST" = "$CURRENT" ]; then echo "T3 Code $CURRENT is up to date"; exit 0; fi
TMP=$(mktemp -d)
wget -q -P "$TMP" "https://github.com/pingdotgg/t3code/releases/download/v${LATEST}/T3-Code-${LATEST}-amd64.deb"
apt install -y "$TMP/T3-Code-${LATEST}-amd64.deb"
rm -rf "$TMP"
