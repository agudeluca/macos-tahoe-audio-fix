#!/bin/bash

PLIST_DEST="/Library/LaunchDaemons/com.local.coreaudio.renice.plist"
SCRIPT_DEST="/usr/local/bin/renice_coreaudio.sh"

echo "🧹 Removing macOS Tahoe Audio Fix..."

sudo launchctl stop com.local.coreaudio.renice 2>/dev/null || true
sudo launchctl unload "$PLIST_DEST" 2>/dev/null || true

sudo rm -f "$PLIST_DEST"
sudo rm -f "$SCRIPT_DEST"

echo "✅ Uninstalled"
