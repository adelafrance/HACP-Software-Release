#!/bin/bash
set -euo pipefail

REPO="adelafrance/HACP-Software-Release"
DEST_PARENT="${HACP_INSTALL_DIR:-$HOME/Desktop}"
MANIFEST_URL="https://github.com/${REPO}/releases/latest/download/release-manifest.json"

echo "Fetching latest HACP-Field macOS release metadata..."
ZIP_URL=$(python3 -c "import json, urllib.request; m=json.loads(urllib.request.urlopen('${MANIFEST_URL}').read()); print(m['assets']['macos-arm64']['url'])")
VER=$(python3 -c "import json, urllib.request; m=json.loads(urllib.request.urlopen('${MANIFEST_URL}').read()); print(m['version'])")

TMP_ZIP="$(mktemp -t hacp_mac_XXXXXX).zip"
trap 'rm -f "$TMP_ZIP"' EXIT

echo "Downloading HACP-Field v${VER} (macOS arm64)..."
curl -fL "$ZIP_URL" -o "$TMP_ZIP"

mkdir -p "$DEST_PARENT"
unzip -qo "$TMP_ZIP" -d "$DEST_PARENT"
xattr -cr "$DEST_PARENT/HACP-Field" 2>/dev/null || true
chmod +x "$DEST_PARENT/HACP-Field/"*.command 2>/dev/null || true

echo ""
echo "Installed HACP-Field (v${VER}) to: ${DEST_PARENT}/HACP-Field"
echo "Double-click Start_HACP.command inside that folder to launch!"
