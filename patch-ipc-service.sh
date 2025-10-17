#!/bin/bash

# Emoji IPC Service Patch for Noctalia Shell
# This script adds the emoji() function to the launcher IPC handler

echo "🔧 Adding emoji IPC function to Noctalia Shell..."

# Check if running as root
if [ "$EUID" -ne 0 ]; then
    echo "This script needs root privileges to modify system files"
    echo "Please run with sudo:"
    echo "sudo ./patch-ipc-service.sh"
    exit 1
fi

# File paths
IPCSERVICE_FILE="/etc/xdg/quickshell/noctalia-shell/Services/IPCService.qml"
BACKUP_FILE="$IPCSERVICE_FILE.backup.$(date +%Y%m%d_%H%M%S)"

# Check if target file exists
if [ ! -f "$IPCSERVICE_FILE" ]; then
    echo "❌ Error: IPCService.qml not found at $IPCSERVICE_FILE"
    echo "Please make sure Noctalia Shell is properly installed"
    exit 1
fi

# Create backup
echo "📦 Creating backup..."
cp "$IPCSERVICE_FILE" "$BACKUP_FILE"

# Patch the file using sed to add the emoji function
echo "📋 Adding emoji function to launcher IPC handler..."

# Find the launcher IPC handler section and add the emoji function after calculator()
# Using sed to insert the new function
sed -i '/function calculator() {/,/}/{
# After the closing brace of calculator function, add the emoji function
/}/a\
    function emoji() {\
      launcherPanel.setSearchText(">emoji ")\
      launcherPanel.toggle()\
    }
}' "$IPCSERVICE_FILE"

# Check if the patch was successful
if grep -q "function emoji()" "$IPCSERVICE_FILE"; then
    echo "✅ Emoji function added successfully!"
else
    echo "❌ Error: Failed to add emoji function"
    echo "Restoring backup..."
    cp "$BACKUP_FILE" "$IPCSERVICE_FILE"
    exit 1
fi

echo
echo "🎉 Patch complete! The emoji IPC function has been added."
echo
echo "📝 Usage examples:"
echo "  quickshell -c noctalia-shell ipc call launcher emoji"
echo "  # Add this to your keybinding configuration"
echo
echo "🔄 To test immediately:"
echo "  quickshell -c noctalia-shell ipc show | grep -A 5 'target launcher'"
echo
echo "⚠️  You may need to restart Noctalia Shell for the changes to take effect"
echo "📁 Backup created at: $BACKUP_FILE"