# dotfiles

Ubuntu 24.04 / GNOME 46 desktop config for a Razer Blade (dual-boot with Windows).

## Install

```bash
git clone <your-repo-url> ~/dotfiles
cd ~/dotfiles
./setup.sh
```

Then log out and back in.

## What's here

| File | Purpose |
|---|---|
| `setup.sh` | Packages, themes, fonts, all gsettings |
| `.zshrc` | Symlinked to `~/.zshrc` |
| `starship.toml` | Symlinked to `~/.config/starship.toml` |

## Machine layout

Two drives. Getting this wrong is what caused the boot failure below.

| Device | Contents |
|---|---|
| `/dev/nvme0n1` (Samsung 970 EVO Plus, 500GB, GPT) | Windows |
| `/dev/sda` (Yeti NT10, 512GB, **MBR**) | Ubuntu |

Ubuntu partitions:

- `/dev/sda2` — ESP, UUID `7625-4C8D`, mounted at `/boot/efi`
- `/dev/sda5` — root, ext4, UUID `eb4b183a-add9-479b-bb25-ab8318e2b575`

The SATA drive uses an **MBR** partition table, so at a GRUB prompt it needs
`part_msdos`, not `part_gpt`.

## Boot recovery

If the machine drops to a `grub>` prompt:

```
set root=(hd1,msdos5)
configfile /boot/grub/grub.cfg
```

If `ls` shows no partitions on a drive, load the module first:

```
insmod part_msdos
insmod ext2
ls
```

Once booted, make it permanent:

```bash
sudo update-grub
sudo grub-install --target=x86_64-efi --efi-directory=/boot/efi \
  --bootloader-id=ubuntu --recheck
```

Verify `/boot/efi/EFI/ubuntu/` contains `grub.cfg`, `grubx64.efi`, `shimx64.efi`.

## Lessons

- **Always simulate driver and kernel purges first:** `sudo apt purge -s <pkgs>`.
  Purging the transitional `nvidia-driver-515`/`-535` packages cascaded and removed
  `nvidia-driver-580` along with them, and left the EFI GRUB config stale. That was
  the root cause of the boot failure — not a disk fault.
- `apt autoremove` lists NVIDIA packages as orphaned on hybrid-graphics laptops even
  when they are in active use. Remove kernels explicitly by name instead.
- After a driver upgrade, `nvidia-smi` reporting a version mismatch just means a
  reboot is pending; the loaded kernel module and userspace libraries disagree.
- The `user-theme` extension requires a full re-login to take effect. There is no
  `Alt+F2` → `r` shell restart under Wayland.
- Tweaks scans theme directories only at startup. Restart it after installing a theme.
- GNOME 46's "Legacy Applications" row is the GTK3 theme setting. GTK4/libadwaita
  apps cannot be themed; expect roughly 40% coverage from a GTK3 theme.
