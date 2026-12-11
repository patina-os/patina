# Raspberry Pi 5

Debian's official 13-backports Raspberry Pi image runs the Pi 5 with the kernel of
trixie-backports; Debian 13's own kernel does not (its Pi 5 tree has no PCIe, so no USB,
network or HDMI). The run is the Pi 4's, with that image:
[`devices/raspberry-pi-4/README.md`](../raspberry-pi-4/README.md). `device.yaml` holds
the facts and the caveats; `docs/hardware.md` records the result. The Pi 500, 500+ and
the Compute Module 5 wait for a tree in Debian's kernel.
