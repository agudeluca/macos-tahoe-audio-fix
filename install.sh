#!/bin/bash
set -e

BASE_URL="https://raw.githubusercontent.com/agudeluca/macos-tahoe-audio-fix/main"

SCRIPT_DEST="/usr/local/bin/renice_coreaudio.sh"
PLIST_DEST="/Library/LaunchDaemons/com.local.coreaudio.renice.plist"

TMP_SCRIPT="/tmp/renice_coreaudio.sh"
TMP_PLIST="/tmp/com.local.coreaudio.renice.plist"

echo "🔧 Installing macOS Tahoe Audio Fix..."

curl -fsSL "$BASE_URL/renice_coreaudio.sh" -o "$TMP_SCRIPT"
curl -fsSL "$BASE_URL/com.local.coreaudio.renice.plist" -o "$TMP_PLIST"

sudo mv "$TMP_SCRIPT" "$SCRIPT_DEST"
sudo chmod +x "$SCRIPT_DEST"

sudo mv "$TMP_PLIST" "$PLIST_DEST"
sudo chown root:wheel "$PLIST_DEST"
sudo chmod 644 "$PLIST_DEST"

sudo launchctl unload "$PLIST_DEST" 2>/dev/null || true
sudo launchctl load -w "$PLIST_DEST"
sudo launchctl start com.local.coreaudio.renice

echo "✅ Installed and running in background"
