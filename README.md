# My Hyprland dotfiles

This snapshot restores the links used by my Arch Linux desktop. It includes the Breeze cursor preference and a map of 11 links into an existing Lyne Dots checkout. **The actual Lyne Dots source files are not bundled.** A fresh clone alone cannot reproduce the desktop.

| Component | Configuration |
| --- | --- |
| Desktop | Hyprland and Quickshell |
| Terminal and shell | Kitty, Zsh and Fastfetch |
| Editor | Neovim |
| Appearance | GTK 3/4, Qt 5/6, Matugen and Breeze cursors |

## Restore the links

Use Bash and GNU coreutils as your normal user. Restore your trusted Lyne Dots directory at `~/.lyne-dots` first. Inspect `links.tsv` for the expected layout. Its columns are the destination relative to your home directory and the source relative to Lyne Dots.

```bash
git clone https://github.com/Codermonkey1/my-dot-files-.git
cd my-dot-files-
bash install.sh --check
```

Review the output, then run `bash install.sh --apply`. To use another source location, export `LYNE_DOTS` with its absolute path before running both commands.

The installer checks every source before making changes. It skips existing files, directories and symlinks, including broken links. It copies the cursor preference only when absent. It does not install packages or restart the session. The cursor setting requires the `breeze_cursors` theme.

To undo a restore, remove only links reported as created during that run and the cursor preference if it was newly copied. Keep the Lyne Dots directory in place while using the links.
