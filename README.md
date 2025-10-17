# Emoji Plugin for Noctalia Shell

A comprehensive emoji picker plugin for Noctalia Shell's application launcher that allows you to search and insert emojis quickly and easily.

## 🚀 Features

- **200+ Emojis** - Comprehensive collection including faces, hearts, animals, food, symbols, and more
- **Smart Search** - Search by emoji name, keywords, or category with fuzzy matching
- **Two Command Modes**:
  - `>emoji [search]` - Full command mode
  - `:[search]` - Quick colon syntax
- **Popular Emojis** - Shows commonly used emojis when no search term is entered
- **Copy to Clipboard** - Selected emojis are automatically copied to clipboard
- **Categories** - Well-organized into categories: Faces, Hearts, Animals, Food & Drink, Hands, Symbols, etc.

## 📋 Usage Examples

```bash
>emoji smile     # Shows 😀 😊 😃 etc.
>emoji cat       # Shows 🐱 🐈 🐈‍⬛ etc.
>emoji heart     # Shows ❤️ 💕 💖 etc.
:rocket          # Shows 🚀 (now included!)
:pizza           # Shows 🍕 🍔 🍟 etc.
:fire            # Shows 🔥 (keywords: fire, hot, flame, burn, lit)
```

## 🎮 Keybinding Support

The plugin includes IPC support for easy keybinding integration:

### Quick Setup
```bash
# 1. Apply IPC patch (see MANUAL_PATCH.md for details)
sudo cp /home/ed/noctalia-emoji-plugin/IPCService-patched.qml /etc/xdg/quickshell/noctalia-shell/Services/IPCService.qml

# 2. Restart Noctalia Shell

# 3. Test IPC call
quickshell -c noctalia-shell ipc call launcher emoji

# 4. Add keybinding (example for Hyprland)
# In hyprland.conf: bindsym $mod+E exec quickshell -c noctalia-shell ipc call launcher emoji
```

For detailed keybinding instructions, see [KEYBINDINGS.md](KEYBINDINGS.md).

## 🎯 Installation

### Prerequisites
- Noctalia Shell installed
- Root access (for system-wide installation)

### Quick Install
```bash
# Clone this repository
git clone https://github.com/YOUR_USERNAME/noctalia-emoji-plugin.git
cd noctalia-emoji-plugin

# Run the installation script
sudo ./install-emoji-plugin.sh

# Edit the launcher configuration
# Add plugin registration to: /etc/xdg/quickshell/noctalia-shell/Modules/Launcher/Launcher.qml

# Restart Noctalia Shell
```

### Manual Installation
1. **Copy the plugin file:**
   ```bash
   sudo cp Modules/Launcher/Plugins/EmojiPlugin.qml /etc/xdg/quickshell/noctalia-shell/Modules/Launcher/Plugins/
   ```

2. **Register the plugin** in `/etc/xdg/quickshell/noctalia-shell/Modules/Launcher/Launcher.qml`:
   ```qml
   // Load emoji plugin
   const emojiPlugin = Qt.createComponent("Plugins/EmojiPlugin.qml").createObject(this)
   if (emojiPlugin) {
     registerPlugin(emojiPlugin)
     Logger.log("Launcher", "Registered: EmojiPlugin")
   } else {
     Logger.error("Launcher", "Failed to load EmojiPlugin")
   }
   ```

3. **Add translations** (optional) to `/etc/xdg/quickshell/noctalia-shell/Assets/Translations/en.json`:
   ```json
   {
     "plugins": {
       "emoji": "Emoji picker",
       "emoji-description": "Emoji picker - search and insert emojis"
     }
   }
   ```

4. **Restart Noctalia Shell**

## 📚 Emoji Categories

- **Faces** - Smiling, sad, angry, surprised, and other face expressions
- **Hearts** - Various colored hearts and love symbols with enhanced keywords
- **Hands** - Hand gestures and signals
- **Animals** - Cats, dogs, birds, and other animals
- **Food & Drink** - Various foods, beverages, and treats
- **Symbols** - Check marks, rockets, fire, and other useful symbols

## 🆕 Recent Updates

### ✨ Added Rocket & More Keywords
- **🚀 Rocket** - Keywords: `rocket`, `space`, `launch`, `fast`, `awesome`, `startup`
- **Enhanced Hearts** - Added keywords like `like`, `favorite`, `care`, `happy`, `sad`
- **Better Food Search** - Added keywords like `slice`, `cheese`, `pepperoni`, `chips`, `side`
- **🔥 Fire** - Added `lit` keyword
- **30+ Additional Symbols** - Including lightbulb, warning, lock, battery, phone, etc.

## 🛠️ Configuration

The plugin can be customized by modifying the `emojiDatabase` array in `EmojiPlugin.qml`:

```qml
{
  name: "Custom Emoji",
  emoji: "😊",
  keywords: ["happy", "smile", "joy", "custom"],
  category: "Custom"
}
```

## 🤝 Contributing

1. Fork this repository
2. Create a feature branch (`git checkout -b feature/new-emojis`)
3. Add your emojis or keywords to the database
4. Commit your changes (`git commit -am 'Add rocket emoji and more keywords'`)
5. Push to the branch (`git push origin feature/new-emojis`)
6. Create a Pull Request

### Adding New Emojis
Follow the format:
```qml
{
  name: "Emoji Name",
  emoji: "🎯",
  keywords: ["keyword1", "keyword2", "category"],
  category: "Category"
}
```

## 🔧 Troubleshooting

**Emojis don't appear:**
1. Ensure the plugin file exists in `/etc/xdg/quickshell/noctalia-shell/Modules/Launcher/Plugins/`
2. Check that the plugin is registered in `Launcher.qml`
3. Verify proper emoji font support on your system
4. Restart Noctalia Shell
5. Check system logs for plugin loading errors

**Search doesn't work:**
- Try different keywords or check emoji spelling
- Use the `>emoji` command to see the full list
- Ensure the emoji database is properly formatted

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Credits

- Built for Noctalia Shell's plugin architecture
- Inspired by modern emoji pickers and terminal-based tools
- Emoji data sourced from Unicode standards

## 📞 Support

- **Issues**: Report bugs or request features on GitHub Issues
- **Discussions**: Join discussions for questions and ideas
- **Noctalia**: [Noctalia Shell GitHub](https://github.com/noctalia-dev/noctalia-shell)

---

⭐ If this plugin helps you, consider giving it a star! 🌟