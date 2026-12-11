# devices/

The only place where architecture- or device-specific files may live. Everything else in
the repository is architecture-free; the base (Debian) carries the hardware support.

An "ARM version" of patina is never a separate release or branch. It is the tested
hardware list in `docs/hardware.md` plus, where a device needs it, a directory here.

```text
devices/<slug>/
  device.yaml       what the device is and what it needs (required); laptops that differ
                    only in their device tree share one directory and are listed under `models`
  README.md         how to get Debian onto it, known caveats (recommended)
  system/           system files, installed under /etc at the same path (as
                    defaults/system/ is) when `patina` detects the device (optional);
                    one that is executable stays so (a script under /etc/grub.d)
  firstboot/        what a disk image made for the device carries for its first boot,
                    before `patina install` (Try patina's, iso/disk/; optional)
  *.sh              glue scripts, only when data cannot express it (firmware extraction)
```

`patina install` detects a device by the `detect` map of its `device.yaml`: fields of
`/sys/class/dmi/id` and the value each must equal, all of them. A machine that boots
with a device tree is detected by `detect_compatible` instead, one of the strings its
tree calls itself compatible with (`/sys/firmware/devicetree/base/compatible`): the
SoC's, where one directory serves a platform. Either way only on the device's `arch`
(`uname -m`): another architecture's machine is never that device. A detected device
writes its `system/` files with the system tuning, then installs its `extra_packages`,
apart from the bundles' packages, so firmware from an area the machine's apt sources
lack (non-free-firmware) is named and stops nothing else; an apt pin among its files
(`system/apt/preferences.d/`) can take its firmware from trixie-backports, as the
Snapdragon laptops do. `patina doctor` checks both, and on a machine that boots with a
device tree, that `/etc/kernel/devicetree` names one of its models' trees and an
installed kernel carries it. Its `settings` replace two values of
`defaults/settings.yaml` when the desktop is rendered, and only these two, neither of
which shows: `speed.wallpaper_size` and `speed.file_indexing` (a machine with one
screen size and a slow processor renders wallpapers at that size and keeps no file
index). The look is not a device's to change. Its `welcome` is one line `patina
welcome` says under its greeting, for what a user of that machine should know at
every login (82 columns at most, the welcome's half of its window). A device with neither key is never detected; its README
says what to do by hand.

A machine whose firmware gives Linux no hardware description boots only when the boot
loader hands the kernel its device tree, so the image must know it before Linux
starts. A model with `menu` under `models` gets an entry of that name in the image's
boot menu ("Install on …"), which loads the model's `dtb` from the live kernel and
adds the device's `kernel_params`; where the product name the firmware reports
matches the model's `smbios`, a regular expression, the entry leads the menu (every
model that matches it, so models that share a product name are named apart), and all
of a device's entries stand in a submenu named by its own `menu`. The installer then
writes the device's `system/` files and the tree's name (`/etc/kernel/devicetree`) to
the disk, before the first boot, which could not happen without them: the one step of
the image that Path A does not run first (`iso/README.md`). Only for a model whose
firmware Debian's archive carries.

Rules:

- A device directory is added only once the device boots Debian's kernel, even if only
  with caveats or from backports; wishes go to the roadmap and `docs/hardware.md`.
- `kernel_params` reach the kernel through GRUB (a `default/grub.d/` file of the
  device's, and the image's boot menu). A board without GRUB carries them as its boot
  firmware's own file under `system/`: a Raspberry Pi's
  `default/raspi-extra-cmdline`, one line, from which raspi-firmware writes
  `cmdline.txt`.
- Files two devices share (the Snapdragon laptops' GRUB script and initramfs hook) are
  copies, changed together; lint checks that they stay the same.
- Glue scripts follow the `bin/` conventions and run only when `patina` detects that device.
- Detect a device by what only it reports (a product name, not a vendor that covers a
  whole family), so no other machine is matched.
- No kernel patches, no out-of-tree modules, no firmware blobs committed to the repository.
  A firmware helper may copy files from a vendor partition on the user's own machine.

`_template/` is the skeleton to copy; tools skip entries starting with `_`.
