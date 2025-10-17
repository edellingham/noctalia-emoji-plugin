#!/bin/bash

# Emoji Plugin Installation Script for Noctalia Shell
# This script installs the emoji plugin to the system directory

echo "🔧 Installing Emoji Plugin for Noctalia Shell..."
echo

# Check if running as root
if [ "$EUID" -ne 0 ]; then
    echo "This script needs root privileges to copy files to /etc/xdg/quickshell/noctalia-shell/"
    echo "Please run with sudo:"
    echo "sudo ./install-emoji-plugin.sh"
    exit 1
fi

# Source directory (where this script is located)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_PLUGIN="$SCRIPT_DIR/Modules/Launcher/Plugins/EmojiPlugin.qml"

# Target directory
TARGET_DIR="/etc/xdg/quickshell/noctalia-shell/Modules/Launcher/Plugins/"
TARGET_PLUGIN="$TARGET_DIR/EmojiPlugin.qml"

# Check if source file exists
if [ ! -f "$SOURCE_PLUGIN" ]; then
    echo "❌ Error: EmojiPlugin.qml not found at $SOURCE_PLUGIN"
    exit 1
fi

# Check if target directory exists
if [ ! -d "$TARGET_DIR" ]; then
    echo "❌ Error: Target directory $TARGET_DIR does not exist"
    echo "Please make sure Noctalia Shell is properly installed"
    exit 1
fi

# Backup existing file if it exists
if [ -f "$TARGET_PLUGIN" ]; then
    echo "📦 Backing up existing EmojiPlugin.qml..."
    cp "$TARGET_PLUGIN" "$TARGET_PLUGIN.backup.$(date +%Y%m%d_%H%M%S)"
fi

# Copy the plugin file
echo "📋 Copying EmojiPlugin.qml to system directory..."
cp "$SOURCE_PLUGIN" "$TARGET_PLUGIN"

# Check if copy was successful
if [ $? -eq 0 ]; then
    echo "✅ Plugin file copied successfully!"
else
    echo "❌ Error: Failed to copy plugin file"
    exit 1
fi

# Set proper permissions
chmod 644 "$TARGET_PLUGIN"
chown root:root "$TARGET_PLUGIN"

echo
echo "📝 Next steps:"
echo "1. Edit /etc/xdg/quickshell/noctalia-shell/Modules/Launcher/Launcher.qml"
echo "2. Add the emoji plugin registration in the Component.onCompleted section:"
echo
echo "   // Load emoji plugin"
echo "   const emojiPlugin = Qt.createComponent(\"Plugins/EmojiPlugin.qml\").createObject(this)"
echo "   if (emojiPlugin) {"
echo "     registerPlugin(emojiPlugin)"
echo "     Logger.log(\"Launcher\", \"Registered: EmojiPlugin\")"
echo "   } else {"
echo "     Logger.error(\"Launcher\", \"Failed to load EmojiPlugin\")"
echo "   }"
echo
echo "3. (Optional) Add translations to /etc/xdg/quickshell/noctalia-shell/Assets/Translations/en.json:"
echo "   \"emoji\": \"Emoji picker\","
echo "   \"emoji-description\": \"Emoji picker - search and insert emojis\""
echo
echo "4. Restart Noctalia Shell"
echo
echo "🎉 Installation complete! Your emoji plugin is ready to use after configuration."