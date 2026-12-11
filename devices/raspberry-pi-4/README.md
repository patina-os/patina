# Raspberry Pi 4 family

The first aarch64 target: the Pi 4 Model B, the Pi 400 and the Compute Module 4.
Nothing here is specific to patina beyond the facts in `device.yaml`: Debian's official
Raspberry Pi image carries the firmware, kernel and device tree, and the layer has no
architecture. This page is the manual validation procedure from the roadmap's Phase 4,
for the Pi 5 too (`devices/raspberry-pi-5/`); `docs/hardware.md` records the result.

patina's arm64 image does not start on a Pi: a Pi's boot ROM reads its own firmware from
the card, not UEFI. Debian's Pi image and Path A are the way.

## What you need

- A Raspberry Pi 4 Model B or Pi 400 with 4 GiB or 8 GiB of RAM (2 GiB runs, but Plasma
  swaps), or a Pi 5. A Pi 3, Zero 2 W or anything with 1 GiB does not run Plasma
  (`docs/hardware.md`).
- A USB SSD (an SD card works for the run, but is slow enough to confuse timing
  problems with real ones). The Pi 4 boots from USB with a bootloader EEPROM from 2020
  or later; `rpi-eeprom-update` on Raspberry Pi OS or `vcgencmd bootloader_version`
  tells.
- Wired network, so the run does not depend on wifi firmware.
- Debian's official Raspberry Pi image, from Debian's cloud team: for a Pi 4 or 400,
  <https://cloud.debian.org/images/cloud/trixie/latest/debian-13-raspi-arm64.tar.xz>;
  for a Pi 5, the one with the kernel of trixie-backports,
  <https://cloud.debian.org/images/cloud/trixie-backports/latest/debian-13-backports-raspi-arm64.tar.xz>.
  It is console only. (The images of raspi.debian.net are older, unofficial and
  superseded by these.)

## The run

Every run starts from a clean reimage, so a result is reproducible and never depends on
leftovers from the previous attempt.

1. Write the image. It is a tar archive holding the disk as `disk.raw`:
   `tar -xOf debian-13-raspi-arm64.tar.xz disk.raw | sudo dd of=/dev/sdX bs=4M conv=fsync status=progress`.
2. Boot, and set the root password on the console, where the first boot asks for it.
   Log in, let the first-boot resize finish, then update:
   `apt update && apt full-upgrade`.
3. Install the desktop Path A assumes, from Debian's archive (the same list the image's
   `modules/packages.conf` installs), and git and curl for Path A; create a regular
   user in the `sudo` group and reboot into SDDM:

   ```sh
   apt install kde-plasma-desktop sddm kwin-wayland plasma-nm plasma-pa pipewire-audio \
     kscreen powerdevil xdg-desktop-portal-kde git curl
   adduser <name> && adduser <name> sudo
   systemctl reboot
   ```

4. Path A, as that user, as the README has it:

   ```sh
   git clone https://github.com/patina-os/patina ~/.local/share/patina
   ~/.local/share/patina/bin/patina install
   ```

   It detects the board (`patina doctor` names it), writes `quiet splash` into
   `/etc/default/raspi-extra-cmdline`, from which raspi-firmware writes the
   firmware's `cmdline.txt`, so the boot splash shows, and renders the wallpapers at
   1920x1080.
5. Run `patina install` a second time: it must change nothing.
6. Record the result as a row in `docs/hardware.md` (status, date, image version, what
   failed), and open an issue for anything that is not a bug in the layer itself. A
   package the run needs goes into `device.yaml`, not into a script; a kernel
   parameter into `system/default/raspi-extra-cmdline`, one line, no comments (a Pi
   has no GRUB, so `kernel_params` would do nothing).

The goal is correctness, not UX: a Pi that ends in the same desktop as the x86_64 VM
is a pass, however long it took.

## Worth checking on the run

- The kernel's tree reserves 64 MiB for the graphics' buffers (CMA); Raspberry Pi OS
  gives 256. If Plasma stalls on a large screen, try `cma=256M` in
  `/etc/default/raspi-extra-cmdline` and `sudo update-initramfs -u`.
- Plasma's Overview (Meta+Tab) was reported black on Pi 4 and Pi 5 under Wayland
  (KDE bug 519099); `KWIN_COMPOSE=O2ES` is said to help. Note what you see.
- On a Pi 5: whether the firmware loads the D0 board's tree (`device.yaml`).

## The generic arm64 live image

With the community UEFI firmware from <https://github.com/pftf/RPi4> a Pi 4 boots like a
generic UEFI machine, but it is a third-party binary that patina neither ships nor
tests. If you use it, the image's boot test (QEMU `virt` machine) is the closest thing
to a reference, and a successful install is worth a row in `docs/hardware.md` too.
