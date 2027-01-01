<div align="center">

<img src="https://raw.githubusercontent.com/caioax/lyne-dots/media/readme/logo-dark.svg" width="110" alt="Lyne">

# Ritz · Lyne Dots

**My Arch Linux desktop on a Lenovo LOQ**  
Hyprland in Lua, Quickshell in QML and a monochrome theme.

[![Arch Linux](https://img.shields.io/badge/Arch_Linux-1793D1?style=flat-square&logo=archlinux&logoColor=white)](https://archlinux.org) [![Hyprland](https://img.shields.io/badge/Hyprland-0.57-58E1FF?style=flat-square&logo=hyprland&logoColor=white)](https://hypr.land) [![Quickshell](https://img.shields.io/badge/Quickshell-QML-7aa2f7?style=flat-square)](https://quickshell.org) [![License](https://img.shields.io/github/license/Codermonkey1/my-dot-files-?style=flat-square&color=bb9af7)](LICENSE) [![Last commit](https://img.shields.io/github/last-commit/Codermonkey1/my-dot-files-?style=flat-square&color=9ece6a)](https://github.com/Codermonkey1/my-dot-files-/commits)

[Highlights](#highlights) · [Gallery](#gallery) · [Wallpapers](#wallpapers) · [Install](#install) · [Reference](#reference)

</div>

## Highlights

- **Mono dark** with a 1920 × 1080 laptop panel at 60 Hz.
- **Super + B** opens the wallpaper picker. Video playback pauses when covered or locked.
- **Super + W** and **Super + M** toggle the WhatsApp and Music workspaces.
- Kitty launches Zsh with Fastfetch. Neovim is the default editor and Firefox is the browser.

## Gallery

<table><tr>
<td width="50%"><img src="https://raw.githubusercontent.com/caioax/lyne-dots/media/readme/themes/mono.webp" alt="Upstream Mono desktop"><br>Mono desktop</td>
<td width="50%"><img src="https://raw.githubusercontent.com/caioax/lyne-dots/media/readme/shell/lock-mono.webp" alt="Upstream Mono lock screen"><br>Lock screen</td>
</tr></table>

These previews come from [Lyne’s gallery](https://github.com/caioax/lyne-dots#gallery). My display and wallpaper choices are stored separately.

## Wallpapers

Place images or videos in [local/.local/wallpapers](local/.local/wallpapers) before preparing a checkout, or add them directly to `~/.local/wallpapers/` on an installed system. Press **Super + B** to choose one. The original video is separate from this snapshot. The [Mono palette](.data/themes/mono.json) and [Matugen templates](.data/matugen) are included.

## Install

This is a personal snapshot for an existing [Lyne installation](https://github.com/caioax/lyne-dots#install). It needs Lyne’s supporting scripts, CLI and installed packages. Use the same Lyne revision as your desktop where possible.

```bash
git clone https://github.com/Codermonkey1/my-dot-files-.git ritz-dots
cd ritz-dots
bash install.sh --check
bash install.sh --prepare "$HOME/ritz-lyne"
```

This builds a separate directory from the committed files in `~/.lyne-dots` and overlays this snapshot. Set `LYNE_DOTS` to use another local Lyne checkout. Your active links stay in place. Review the result before copying individual settings into your installation.

**Laptop settings** — Check [GPU order](hyprland/.config/hypr/local/gpus.lua), [monitor rules](hyprland/.config/hypr/local/monitors.lua) and the [Copilot shutdown shortcut](hyprland/.config/hypr/local/copilot-shutdown.lua) before enabling them on another machine.

## Update

Run `git pull --ff-only` in this repository and prepare a new directory. Compare it with the previous one before applying changes. A Lyne update can change the format of local settings.

## Reference

<details open>
<summary><b>Keyboard shortcuts</b></summary>

| Shortcut | Action |
| --- | --- |
| Super + Enter | Open Kitty |
| Super + D | Open Dolphin |
| Super + Z | Open Firefox |
| Super + B | Choose wallpaper |
| Super + / | Maximize |
| Super + F | Fullscreen |
| Super + Shift + Space | Toggle floating |
| Super + Q | Close window |

See [keybinds.lua](hyprland/.config/hypr/conf/keybinds.lua) and [state.json](quickshell/.config/quickshell/state.json) for defaults and overrides.

</details>

<details>
<summary><b>Repository layout</b></summary>

| Package | Contents |
| --- | --- |
| [hyprland](hyprland/.config/hypr) | Lua configuration, keybindings and local overrides |
| [quickshell](quickshell/.config/quickshell) | Bar, launcher, dashboard, settings, lock screen and services |
| [kitty](kitty/.config/kitty) · [zsh](zsh) · [fastfetch](fastfetch) | Terminal, shell and startup display |
| [nvim](nvim/.config/nvim) | Editor and plugin settings |
| [theming](theming) | GTK, Qt and Breeze cursor settings |
| [local](local/.local) | Wallpaper directory |
| [.data](.data) | Mono theme, Quickshell defaults and Matugen templates |

</details>

## Credits

Based on [caioax/lyne-dots](https://github.com/caioax/lyne-dots). Lyne provides the desktop, logo, preview images and supporting data. Codermonkey1’s snapshot includes laptop settings, shortcuts and a separate checkout preparation script. Personal paths and panel identifiers were removed on 1 January 2027.

## License

[GNU GPL v3](LICENSE). Upstream assets remain credited to their creators.
