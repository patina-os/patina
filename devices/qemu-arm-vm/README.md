# QEMU arm64 virtual machine

patina in QEMU's `virt` machine on an Arm host: UTM's QEMU mode on a Mac, or QEMU on
Linux or Windows on Arm. The machine boots UEFI, so both of patina's ways work: the
arm64 image (`patina-arm64.hybrid.iso`, "Install patina") or Debian 13's arm64 netinst
and then Path A. `docs/vm-run.md` is the run, with a section for Arm.

## What patina adds here

`patina install` detects the machine by its firmware's product name (`device.yaml`) and
installs `spice-vdagent`, for copy and paste with the host and a screen that follows the
window, and `qemu-guest-agent`, so the host can shut it down. spice-vdagent shares the
clipboard only in an X11 session, so the login screen starts Plasma's X11 session here
(`system/sddm.conf.d/qemu-arm-vm.conf`); delete the file and log in again for Wayland.

## UTM on a Mac

- New virtual machine: **Virtualize**, Linux, *not* "Use Apple Virtualization" (that
  mode is another machine, without the agent's channel).
- Display: `virtio-gpu-gl-pci` (GPU accelerated); 4 CPU cores, 8 GB of memory, a
  64 GB NVMe disk.
- Boot ISO: patina's arm64 image, or Debian's arm64 netinst. With the netinst, leave
  the root password empty so your user gets sudo, and pick KDE Plasma.
- After the install, remove the ISO from the CD drive and start again.

## Caveats

- Under KVM (an Arm Linux host with libvirt, an Arm cloud) the product name is "KVM
  Virtual Machine", which patina does not match: the agent is installed by hand there,
  if wanted.
- Without GPU acceleration the machine draws on its processor and is slow.
