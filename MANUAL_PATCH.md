# Manual IPC Patch Instructions

Since the automated patch script requires root access, here are the manual steps to add the emoji IPC function:

## 🔧 Manual Patch Steps

### 1. Backup the original file
```bash
sudo cp /etc/xdg/quickshell/noctalia-shell/Services/IPCService.qml /etc/xdg/quickshell/noctalia-shell/Services/IPCService.qml.backup
```

### 2. Copy the patched version
```bash
sudo cp /home/ed/noctalia-emoji-plugin/IPCService-patched.qml /etc/xdg/quickshell/noctalia-shell/Services/IPCService.qml
```

### 3. Restart Noctalia Shell
```bash
# Restart your session or restart Noctalia Shell
```

### 4. Test the IPC function
```bash
quickshell -c noctalia-shell ipc show | grep -A 5 'target launcher'
```

You should see:
```
target launcher
  function toggle(): void
  function calculator(): void
  function clipboard(): void
  function emoji(): void
```

### 5. Test the emoji call
```bash
quickshell -c noctalia-shell ipc call launcher emoji
```

This should open the emoji picker!

## 🎯 Alternative: Edit the file directly

If you prefer to edit the file directly, add these lines to the launcher IPC handler in `/etc/xdg/quickshell/noctalia-shell/Services/IPCService.qml`:

```qml
    function emoji() {
      launcherPanel.setSearchText(">emoji ")
      launcherPanel.toggle()
    }
```

Add this right after the `calculator()` function (around line 75).

## 🔄 Verification

After applying the patch and restarting, you can set up keybindings as described in [KEYBINDINGS.md](KEYBINDINGS.md).