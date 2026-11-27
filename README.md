# GTA 6 GRUB Theme

A clean, minimal, dark GRUB theme with a GTA 6 style sunset wallpaper.

![Preview](preview.png)

- 1920x1080, left-aligned menu with a pink selection bar
- Icons for Ubuntu, Debian, Fedora, Arch, Mint, openSUSE, Manjaro, Pop!_OS, Kali, elementary, EndeavourOS, NixOS, Gentoo, CentOS, RHEL and Windows
- Tux icon for any other Linux entry

## Install

### Script

```sh
git clone https://github.com/edu2004eu/gta6-grub-theme.git
cd gta6-grub-theme
./install.sh
```

The script copies the theme to `/boot/grub/themes/gta6`, sets `GRUB_THEME`, `GRUB_GFXMODE` and `GRUB_TERMINAL_OUTPUT` in `/etc/default/grub`, and regenerates the GRUB config. It saves a backup to `/etc/default/grub.bak-gta6`.

### Manual

1. Copy the `gta6` folder:
   ```sh
   sudo cp -r gta6 /boot/grub/themes/
   ```
2. Edit `/etc/default/grub`:
   ```sh
   GRUB_THEME="/boot/grub/themes/gta6/theme.txt"
   GRUB_GFXMODE="1920x1080,auto"
   GRUB_TERMINAL_OUTPUT="gfxterm"
   ```
3. Regenerate the config:
   ```sh
   sudo update-grub
   ```
   On Fedora, Arch and openSUSE:
   ```sh
   sudo grub2-mkconfig -o /boot/grub2/grub.cfg
   ```
   Use `/boot/efi/EFI/fedora/grub.cfg` as the output path on Fedora UEFI systems that need it.

## Customize

- **Wallpaper**: replace `gta6/background.png` with a 1920x1080 image.
- **Other resolutions**: the layout uses fixed pixel positions in `gta6/theme.txt`. Adjust `left` and `top` values for other screens.
- **Icons**: GRUB picks an icon from the `--class` of each menu entry. Add a 40x40 PNG named after the class to `gta6/icons/`.

## Notes

- Secure Boot can stop custom fonts from loading. See the Arch forum post on signing GRUB fonts if the menu text is missing.
- The firmware settings entry has no class on most systems, so it shows no icon.

## Credits

- Distro logos from [Simple Icons](https://simpleicons.org) (CC0). All logos are trademarks of their owners.
- Font: Noto Sans (SIL OFL).
- Wallpaper artwork is by Rockstar Games and is not covered by this repository's license.

## License

The theme files and scripts are MIT licensed. See [LICENSE](LICENSE).
