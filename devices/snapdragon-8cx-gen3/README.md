# Snapdragon 8cx Gen 3 laptops

The ThinkPad X13s and the other laptops with Qualcomm's SC8280XP. Debian 13 runs on the
X13s from its own kernel and firmware, installed by Debian's own netinst as Debian's
page for it has it: <https://wiki.debian.org/InstallingDebianOn/Thinkpad/X13s>. Nobody
has run patina on one yet, so the status is untested. `device.yaml` holds the facts,
`docs/hardware.md` records results.

## What is different from a PC

- No usable ACPI tables: the boot loader loads the model's device tree
  (`qcom/sc8280xp-lenovo-thinkpad-x13s.dtb`) and passes it to the kernel. patina's
  arm64 image has an entry for it ("Install on ThinkPad X13s", which leads the menu
  where the firmware reports machine type 21BX or 21BY), and its installer writes the
  files below to the disk. Secure Boot off: GRUB loads no device tree while it is on.
- The kernel needs `arm64.nopauth` on its command line.
- Debian 13's own kernel (6.12) carries the tree and the drivers; the arm64 image
  installs the newer one of trixie-backports, as it does on every Arm machine.
- `firmware-qcom-soc` carries the X13s's firmware (`qcom/sc8280xp/LENOVO/21BX/`); the
  one of trixie-backports also its video decoder. `protection-domain-mapper` and
  `qrtr-tools` start the DSPs' services: the battery's and the sound's.

## What patina writes on these laptops

`system/`, written by the installer before the first boot and by `patina install` on a
detected laptop (`detect_compatible`: the SoC's name in the device tree). The first and
last are the Snapdragon X Elite's files, changed together with them.

- `grub.d/09_patina-devicetree`: GRUB loads the device tree `/etc/kernel/devicetree`
  names, the newest kernel's copy, before its menu. The installer writes that name;
  on a system Debian's installer put there, you do:
  `echo qcom/sc8280xp-lenovo-thinkpad-x13s.dtb | sudo tee /etc/kernel/devicetree`,
  then `sudo update-grub`. `patina doctor` checks it.
- `default/grub.d/patina-snapdragon-8cx-gen3.cfg`: `arm64.nopauth`, on every entry.
- `initramfs-tools/conf.d/zz-patina-snapdragon-8cx-gen3.conf`: Debian's full initramfs
  in place of patina's small one, which holds the USB-C, interconnect and IPC drivers
  the wiki adds to the initramfs.
- `initramfs-tools/hooks/patina-snapdragon-backlight`: the one driver of the wiki's
  list that the full set leaves out, `leds_qcom_lpg`, which the backlight hangs on.
- `apt/preferences.d/patina-snapdragon-8cx-gen3`: the firmware from trixie-backports,
  where apt's sources have it.

## Path A on an X13s

Install Debian 13 with Debian's netinst as the wiki has it (`arm64.nopauth`, the tree
on the EFI partition, the modules for the initramfs), then patina's Path A as on any
machine. `patina install` detects the laptop and writes the files above; write
`/etc/kernel/devicetree` as said there, so GRUB keeps loading the tree after a kernel
update.

## Known caveats to expect

- Bluetooth needs its address set by hand (the wiki: a udev rule and a unit), and
  wifi takes a random address at each boot.
- The camera works once per start; suspend drains the battery within a day.
- The Windows Dev Kit 2023, the Surface Pro 9 5G and the MateBook E Go have trees in
  Debian's kernel but no firmware in Debian; they wait like the X Elite models that
  lack theirs.
