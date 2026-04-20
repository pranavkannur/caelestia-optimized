# 🐧 Personal Dotfiles (ASUS / Arch Linux)

Personal dotfile repository for my ASUS ROG/TUF machine running Arch Linux with Hyprland.

## ✨ Configuration Highlights
- **Device-Specific:** Optimized for NVIDIA/Wayland and ASUS laptop hardware.
- **Hyprland:** Custom window manager with tailored keybinds.
- **Caelestia Shell:** Personalized status bar and environment.
- **Tools:** Themed configurations for `btop`, `htop`, `nvtop`, and `fastfetch`.

## 🚀 Deployment

### 1. Clone the repository
```bash
git clone https://github.com/pranavkannur/caelestia-optimized.git ~/conf
cd ~/conf
```

### 2. Run the deployment script
```bash
./install.sh
```

## ⌨️ Keybindings (Hyprland)

| Keybind | Action |
| :--- | :--- |
| `Super + T` | Open Terminal |
| `Super + W` | Open Browser |
| `Super + E` | Open File Explorer |
| `Super + C` | Open Editor |
| `Super + Q` | Close Active Window |
| `Super + F` | Fullscreen |
| `Super + Alt + Space` | Toggle Floating |
| `Super + 1-0` | Switch to Workspace 1-10 |
| `Super + Alt + 1-0` | Move Window to Workspace 1-10 |
| `Super + N` | Open Notifications |
| `Super + L` | Lock Screen |
| `Ctrl + Alt + Del` | Session Menu |
| `XF86Launch1` (ROG Key) | Toggle System Monitor |
| `XF86Launch4` (Fan Key) | Cycle Fan Profiles |

## 🛠️ Troubleshooting

### 1. NVIDIA Stability (Flickering or Crashes)
If you experience flickering or `GSP RM heartbeat timed out` errors:
- **Fix:** Ensure `nvidia.NVreg_EnableGpuFirmware=0` is set in your bootloader parameters.
- **Fix:** Check `.config/hypr/hyprland/env.conf` to ensure `LIBVA_DRIVER_NAME=nvidia` is set.

### 2. ASUS Hardware Keys not working
- **Fix:** Install `asusctl` and `supergfxd`.
- **Fix:** Ensure the `asus-run-on-gpu` service is active if using a dGPU.

### 3. Caelestia Shell fails to start
- **Fix:** Run `caelestia shell -d` to see debug logs.
- **Fix:** Ensure `~/.config/caelestia/shell.json` exists.

### 4. Broken Symlinks
If configurations aren't applying:
- **Fix:** Run `./install.sh` again to ensure symlinks are correctly pointed to `~/conf`.

## 🔧 Hardware Support (ASUS)
Optimized for ASUS ROG/TUF laptops via `asusctl` and custom Hyprland binds for the ROG key (`XF86Launch1`).

---
*Created by Pranav*
