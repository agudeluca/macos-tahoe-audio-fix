#!/bin/bash

set -e

SCRIPT_DEST="/usr/local/bin/renice_coreaudio.sh"
PLIST_DEST="/Library/LaunchDaemons/com.local.coreaudio.renice.plist"

echo "🔧 Installing macOS Tahoe Audio Fix..."

sudo cp renice_coreaudio.sh "$SCRIPT_DEST"
sudo chmod +x "$SCRIPT_DEST"

sudo cp com.local.coreaudio.renice.plist "$PLIST_DEST"
sudo chown root:wheel "$PLIST_DEST"
sudo chmod 644 "$PLIST_DEST"

sudo launchctl unload "$PLIST_DEST" 2>/dev/null || true
sudo launchctl load -w "$PLIST_DEST"
sudo launchctl start com.local.coreaudio.renice

echo "✅ Installed and running in background"
