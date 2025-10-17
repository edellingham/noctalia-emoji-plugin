# Keybinding Guide for Emoji Plugin

This guide shows how to set up keybindings to quickly access the emoji picker in Noctalia Shell.

## 🎯 IPC Call Available

After applying the IPC service patch, you can use this command:

```bash
quickshell -c noctalia-shell ipc call launcher emoji
```

## ⌨️ Setting Up Keybindings

### 1. Apply IPC Patch First

```bash
# Navigate to the emoji plugin directory
cd /home/ed/noctalia-emoji-plugin

# Apply the IPC service patch
sudo ./patch-ipc-service.sh

# Restart Noctalia Shell to apply changes
```

### 2. Test the IPC Call

```bash
# This should open the emoji picker
quickshell -c noctalia-shell ipc call launcher emoji

# Verify it's available
quickshell -c noctalia-shell ipc show | grep -A 5 'target launcher'
```

### 3. Configure Your Window Manager

#### For Hyprland Users

Add this to your `hyprland.conf`:

```ini
# Emoji picker keybinding
bind = $mainMod, E, exec, quickshell -c noctalia-shell ipc call launcher emoji

# Alternative: Use Super+Shift+E if Super+E is taken
bind = $mainMod SHIFT, E, exec, quickshell -c noctalia-shell ipc call launcher emoji

# Or use a dedicated emoji key
bind = , XF86Emoji, exec, quickshell -c noctalia-shell ipc call launcher emoji
```

#### For Niri Users

Add this to your `config.kdl`:

```kdl
// Emoji picker keybinding
spawn-at-startup "quickshell" "-c" "noctalia-shell"
keybind {
    mods = [Super]
    key = "E"
    action = spawn "quickshell" "-c" "noctalia-shell" "ipc" "call" "launcher" "emoji"
}

// Alternative binding
keybind {
    mods = [Super, Shift]
    key = "E"
    action = spawn "quickshell" "-c" "noctalia-shell" "ipc" "call" "launcher" "emoji"
}
```

#### For Sway Users

Add this to your `config`:

```conf
# Emoji picker keybinding
bindsym $mod+E exec quickshell -c noctalia-shell ipc call launcher emoji

# Alternative binding
bindsym $mod+Shift+E exec quickshell -c noctalia-shell ipc call launcher emoji
```

#### For i3 Users

Add this to your i3 config:

```i3
# Emoji picker keybinding
bindsym $mod+E exec quickshell -c noctalia-shell ipc call launcher emoji

# Alternative binding  
bindsym $mod+Shift+E exec quickshell -c noctalia-shell ipc call launcher emoji
```

#### For KDE Plasma Users

1. Open **System Settings** → **Shortcuts** → **Custom Shortcuts**
2. Click **Add** → **Command** → **New Command**
3. Set:
   - **Name**: Emoji Picker
   - **Comment**: Open Noctalia emoji picker
   - **Command**: `quickshell -c noctalia-shell ipc call launcher emoji`
4. Set your preferred keybinding (e.g., Ctrl+Alt+E)

#### For GNOME Users

1. Install `gnome-tweaks`
2. Open **Tweaks** → **Keyboard & Mouse** → **Additional Layout Options**
3. Or use **Settings** → **Keyboard** → **Keyboard Shortcuts**
4. Add a custom shortcut:
   - **Name**: Emoji Picker
   - **Command**: `quickshell -c noctalia-shell ipc call launcher emoji`
   - **Shortcut**: Set your preferred binding

#### For XFCE Users

1. Open **Settings** → **Keyboard** → **Application Shortcuts**
2. Click **Add**
3. Set:
   - **Command**: `quickshell -c noctalia-shell ipc call launcher emoji`
   - **Shortcut**: Set your preferred binding

### 4. Alternative Methods

#### Using a Script (Recommended)

Create a script to handle the emoji picker:

```bash
#!/bin/bash
# Save this as /usr/local/bin/noctalia-emoji
#!/bin/bash
quickshell -c noctalia-shell ipc call launcher emoji
```

```bash
sudo tee /usr/local/bin/noctalia-emoji > /dev/null << 'EOF'
#!/bin/bash
quickshell -c noctalia-shell ipc call launcher emoji
EOF

sudo chmod +x /usr/local/bin/noctalia-emoji
```

Now you can bind the command `noctalia-emoji` instead of the full quickshell command.

#### Using Desktop Entry

Create a desktop entry:

```ini
# ~/.local/share/applications/noctalia-emoji.desktop
[Desktop Entry]
Type=Application
Name=Emoji Picker
Comment=Open Noctalia emoji picker
Exec=quickshell -c noctalia-shell ipc call launcher emoji
Terminal=false
Categories=Utility;
```

Then bind `gtk-launch noctalia-emoji` as your keybinding.

## 🎮 Recommended Keybindings

Here are some popular keybinding choices:

### Recommended Primary
- **Super+E** - Most common for emoji/emoticon launchers
- **Super+Shift+E** - Good alternative if Super+E is taken
- **Ctrl+Alt+E** - Works in most desktop environments

### Other Options
- **Super+.` - Discord-style emoji picker
- **Super+:** - Colon syntax reference
- **Ctrl+;** - Less commonly used
- **F12** - Function key option
- **XF86Emoji** - Dedicated emoji key (if available)

## 🔧 Troubleshooting

### Keybinding Doesn't Work

1. **Check IPC function exists**:
   ```bash
   quickshell -c noctalia-shell ipc show | grep emoji
   ```

2. **Test manual command**:
   ```bash
   quickshell -c noctalia-shell ipc call launcher emoji
   ```

3. **Restart Noctalia Shell**:
   - The IPC changes might require a restart

4. **Check command path**:
   ```bash
   which quickshell
   # Should return: /usr/sbin/quickshell
   ```

5. **Verify configuration name**:
   ```bash
   quickshell list
   # Look for noctalia-shell in the output
   ```

### Common Issues

- **Path issues**: Make sure `quickshell` is in your PATH
- **Permissions**: Some environments need sudo for system-wide changes
- **Configuration name**: Verify your Noctalia config is named `noctalia-shell`
- **IPC service**: Make sure the IPC patch was applied correctly

## 📱 Integration with Other Tools

### Using with Rofi/Wofi

You could create a wrapper script that combines the emoji picker with other tools:

```bash
#!/bin/bash
# /usr/local/bin/emoji-launcher
if command -v wofi &> /dev/null; then
    quickshell -c noctalia-shell ipc call launcher emoji
else
    echo "Noctalia Shell not available"
    exit 1
fi
```

### Using with Dmenu

Alternative if quickshell isn't available:

```bash
#!/bin/bash
# Fallback to dmenu-based emoji picker
echo "😀 Smiling\n❤️ Heart\n🚀 Rocket" | dmenu -p "Emoji:" | cut -d' ' -f1 | xclip -selection clipboard
```

## 🚀 Quick Setup Commands

```bash
# 1. Apply IPC patch
sudo /home/ed/noctalia-emoji-plugin/patch-ipc-service.sh

# 2. Create convenience script
sudo tee /usr/local/bin/noctalia-emoji > /dev/null << 'EOF'
#!/bin/bash
quickshell -c noctalia-shell ipc call launcher emoji
EOF
sudo chmod +x /usr/local/bin/noctalia-emoji

# 3. Test it
noctalia-emoji

# 4. Add your keybinding using your window manager's preferred method
# Example for Hyprland: bindsym $mod+E exec noctalia-emoji
```

Now you have a fully functional emoji picker accessible via your favorite keybinding! 🎉