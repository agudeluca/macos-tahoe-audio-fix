# macOS Tahoe Audio Fix

Persistent priority boost for `coreaudiod` to reduce audio glitches, latency spikes and dropouts on macOS.

## ✨ What it does

This utility installs a LaunchDaemon that continuously ensures the macOS Core Audio daemon (`coreaudiod`) runs with maximum CPU scheduling priority (`nice -20`).

This is especially useful for:
- DAWs (Ableton, Logic, Bitwig)
- USB / Thunderbolt audio interfaces
- Bluetooth audio instability
- Low-latency streaming setups

---

## ⚙️ Installation

Clone the repo:

```bash
git clone https://github.com/agudeluca/macos-tahoe-audio-fix.git
cd macos-tahoe-audio-fix
chmod +x install.sh
./install.sh
```

The fix will run automatically in the background and persist across reboots.

---

## 🧹 Uninstall

```bash
chmod +x uninstall.sh
./uninstall.sh
```

---

## 🔍 How it works

- A background script polls for `coreaudiod`
- If detected, it applies `renice -20`
- LaunchDaemon ensures persistence and auto-restart

---

## ⚠️ Notes

- Requires administrator privileges
- Designed for performance tuning, not general use
- Very low CPU overhead (~0%)

---

## 📜 License

MIT
