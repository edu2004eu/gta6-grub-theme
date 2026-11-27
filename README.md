# GTA 6 GRUB Theme

A clean, minimal, dark GRUB theme with a GTA 6 style sunset wallpaper.

![Preview](preview.png)

- 1920x1080, left-aligned menu with a pink selection bar
- Icons for Ubuntu, Debian, Fedora, Arch, Mint, openSUSE, Manjaro, Pop!_OS, Kali, elementary, EndeavourOS, NixOS, Gentoo, CentOS, RHEL and Windows
- A chip icon for the memory test entry
- Tux icon for any other Linux entry

## Install

### Script

```sh
git clone https://github.com/edu2004eu/gta6-grub-theme.git
cd gta6-grub-theme
./install.sh
```

Pass your screen's native resolution, with fallbacks, as the first argument. For a 3440x1440 screen:

```sh
./install.sh 3440x1440,1920x1080,auto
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

- **Wallpaper**: replace `gta6/background.png` with a 16:9 image. Make its left edge dark, because the menu sits there.
- **Screen sizes**: the menu position uses percentages, and the wallpaper keeps its aspect ratio and sits on the right. On ultrawide screens, the extra space on the left is dark.
- **Resolution**: set `GRUB_GFXMODE` to your native resolution, followed by fallbacks. `auto` alone can pick a low mode such as 1024x768, which looks pixelated and stretched. A non-native mode, such as 1920x1080 on a 3440x1440 screen, stretches the picture. To list the modes your firmware offers, press `c` at the GRUB menu and run `videoinfo`. If the menu is slow to redraw, try a lower mode with the same aspect ratio.
- **Text size**: fonts have a fixed pixel size. Generate other sizes with `grub-mkfont -s <size> -o <name>.pf2 <font.ttf>` and change the `font` lines in `gta6/theme.txt`.
- **Icons**: GRUB picks an icon from the `--class` of each menu entry. Add a 40x40 PNG named after the class to `gta6/icons/`.

## Notes

- After you pick an entry, the screen turns black until the system splash appears. GRUB draws its text console at that point, and it cannot be made transparent.
- Secure Boot can stop custom fonts from loading. See the Arch forum post on signing GRUB fonts if the menu text is missing.
- The firmware settings entry has no class on most systems, so it shows no icon.

## Credits

- Distro logos from [Simple Icons](https://simpleicons.org) (CC0). All logos are trademarks of their owners.
- Font: Noto Sans (SIL OFL).
- Wallpaper artwork is by Rockstar Games and is not covered by this repository's license.

## License

The theme files and scripts are MIT licensed. See [LICENSE](LICENSE).
