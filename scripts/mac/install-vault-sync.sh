#!/bin/bash
# Installs Vault Sync as a launchd agent that runs every 15 minutes while logged in.
# Usage: bash scripts/mac/install-vault-sync.sh

HERE="$(cd "$(dirname "$0")" && pwd)"
SCRIPT="$HERE/vault-sync.sh"
PLIST="$HOME/Library/LaunchAgents/com.brain.vault-sync.plist"
chmod +x "$SCRIPT"
mkdir -p "$HOME/Library/LaunchAgents"

cat > "$PLIST" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key><string>com.brain.vault-sync</string>
  <key>ProgramArguments</key><array><string>/bin/bash</string><string>$SCRIPT</string></array>
  <key>StartInterval</key><integer>900</integer>
  <key>RunAtLoad</key><true/>
  <key>EnvironmentVariables</key><dict><key>PATH</key><string>/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin</string></dict>
</dict>
</plist>
EOF

launchctl unload "$PLIST" 2>/dev/null
launchctl load "$PLIST"
sleep 5
echo "Vault Sync installed. Check agent/vault-sync.log for a new line."
tail -3 "$(cd "$HERE" && git rev-parse --show-toplevel)/agent/vault-sync.log" 2>/dev/null
