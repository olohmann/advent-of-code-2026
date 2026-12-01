#!/usr/bin/env bash
# Installs editor tooling into the repo (nothing global):
#   - roslyn-language-server (C# LSP) via the local dotnet tool manifest
#   - netcoredbg (debug adapter for Zed/Neovim) into .tools/netcoredbg
set -euo pipefail
cd "$(dirname "$0")"

NETCOREDBG_VERSION="3.2.0-1092"

dotnet tool restore

case "$(uname -s)-$(uname -m)" in
    Darwin-arm64)   ASSET="netcoredbg-osx-arm64.zip" ;;
    Linux-x86_64)   ASSET="netcoredbg-linux-amd64.tar.gz" ;;
    Linux-aarch64)  ASSET="netcoredbg-linux-arm64.tar.gz" ;;
    *) echo "No netcoredbg build for $(uname -s)-$(uname -m); skipping debugger." >&2; exit 0 ;;
esac

DEST=".tools/netcoredbg"
if [[ -x "$DEST/netcoredbg" ]] && "$DEST/netcoredbg" --version 2>/dev/null | grep -q "${NETCOREDBG_VERSION%%-*}"; then
    echo "netcoredbg $NETCOREDBG_VERSION already installed"
    exit 0
fi

TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
curl -fsSL -o "$TMP/$ASSET" \
    "https://github.com/Samsung/netcoredbg/releases/download/$NETCOREDBG_VERSION/$ASSET"

rm -rf "$DEST"
mkdir -p .tools
case "$ASSET" in
    *.zip)    unzip -q "$TMP/$ASSET" -d .tools ;;
    *.tar.gz) tar -xzf "$TMP/$ASSET" -C .tools ;;
esac
# macOS quarantines downloaded binaries; clear it so the debugger can start.
if [[ "$(uname -s)" == "Darwin" ]]; then
    xattr -dr com.apple.quarantine "$DEST" 2>/dev/null || true
fi

echo "Installed netcoredbg $NETCOREDBG_VERSION to $DEST"
