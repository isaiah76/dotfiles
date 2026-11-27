# dotfiles

Arch Linux monochrome Wayland desktop configuration centered around **MangoWM**, **mangobar**, **fuzzel**, and **foot**.

## Included Configs

| Repository Path | Target Path | Description |
| :--- | :--- | :--- |
| `config/mango` | `~/.config/mango` | MangoWM config, keybinds, window rules, monitors, autostart, and helper scripts |
| `config/mangobar` | `~/.config/mangobar` | Status bar layout (`config.jsonc`) and styling (`style.css`) |
| `config/fuzzel` | `~/.config/fuzzel` | Application launcher and dmenu styling (`fuzzel.ini`) |
| `config/foot` | `~/.config/foot` | Terminal emulator configuration (`foot.ini`) |
| `config/mako` | `~/.config/mako` | Notification daemon styling and behavior |
| `config/wlogout` | `~/.config/wlogout` | Session/power menu layout, stylesheet, and icons |
| `config/waypaper` | `~/.config/waypaper` | Wallpaper manager configuration (`swaybg` backend) |
| `config/xdg-desktop-portal` | `~/.config/xdg-desktop-portal` | Wayland portal routing (`mango-portals.conf`) |
| `config/environment.d` | `~/.config/environment.d` | User session environment variables (`qt.conf`) |

## Installation

`install.sh` symlinks each directory in `config/` into `~/.config/` (directory-level symlinks so tools that rewrite their configs in-place, such as `waypaper` or `toggle-animations.sh`, keep working seamlessly). Any existing configs at those paths are automatically moved to `~/.local/share/dotfiles-backups/<timestamp>/` before linking.

```bash
git clone <your-repo-url> ~/Projects/dotfiles
cd ~/Projects/dotfiles

# Preview changes without modifying anything
./install.sh --dry-run

# Back up existing configs and create symlinks
./install.sh
```

## Dependencies (Arch / AUR)

Core packages and utilities referenced by these configs and scripts:

- **Window Manager & Bar**: `mango`, `mangobar`
- **Launcher, Terminal & Notifications**: `fuzzel`, `foot`, `mako`
- **Wallpaper & Logout**: `waypaper`, `swaybg`, `wlogout`
- **Clipboard & Screenshots**: `cliphist`, `wl-clipboard`, `grim`, `slurp`, `satty`, `hyprpicker`
- **System Controls & Tray**: `brightnessctl`, `wireplumber`, `pamixer`, `pavucontrol`, `libnotify`, `jq`, `wlr-randr`, `network-manager-applet`
- **Portals & Qt Theme**: `xdg-desktop-portal-wlr`, `xdg-desktop-portal-gtk`, `qt6ct`

## Notes for Other Machines

- **`config/mango/monitors.conf`**: Configured for `eDP-1` (`1920x1080@60`). Adjust the output name, resolution, and scale for your display.
- **`config/waypaper/config.ini`**: Points to `~/wallpapers/kagome.jpg` and uses `/home/isaiah/.config/waypaper/style.css`; update these paths if your username or wallpaper directory differs.
- **`config/wlogout/style.css`**: Uses `/home/isaiah/.config/wlogout/icons/*.png` URLs for button icons; update the username path if deploying under a different user.
