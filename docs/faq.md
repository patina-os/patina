# FAQ

**Is this a new distribution?**
It's an OS based on Debian: a layer on stock Debian, and a live image that only
automates installing that layer. No patina kernel, package repository or rebuilt
package, ever. Security is Debian's job.

**Is it Omarchy for KDE?**
It borrows [Omarchy](https://omarchy.org)'s polish, themes, quick branded install and
`git pull` plus migrations updates. Not its tiling-first UX, patched kernel or package
repository. Themes are desktop-agnostic data, so a Hyprland rendering can follow later.

**Why Debian?**
The strictest free-software archive of the large bases, the broadest arm64 support, a
two-year stable cycle that keeps maintenance low, and the ecosystem: third-party
installers, vendor packages and manuals assume apt. Debian 13 ships Plasma 6.

**Wasn't this on openSUSE?**
It started there and switched before anything shipped. openSUSE has better Plasma polish
and the Open Build Service; Debian has the ecosystem users actually meet. The openSUSE
backend stays as data.

**Is it fast like CachyOS?**
It copies what makes CachyOS fast and is configuration: zram, I/O schedulers, memory and
systemd settings, a lean boot, low-latency Plasma defaults. Not the custom kernel or
rebuilt packages: patina owns nothing that gets CVEs.

**Why Plasma?**
The most complete free desktop. It already handles the cross-app consistency (GTK,
Flatpak portals) a layer would otherwise have to build. Hyprland may come later as an
add-on.

**Does it run on ARM?**
Yes, aarch64 is first-class: every change runs in an aarch64 container in CI. The arm64
image has boot entries for Snapdragon X Elite laptops; real hardware also starts with the
Raspberry Pi 4. Never a separate ARM edition. See [hardware.md](hardware.md).

**And on a Mac?**
Apple Silicon: in a VM today, Debian 13 for arm64 in UTM, then
[Path A](../README.md#install). Natively once Debian's kernel supports these Macs.

**Can I use it on Fedora or openSUSE?**
Not yet. The package manifest is base-agnostic by design, but other backends come only
after both install paths are stable on Debian.

**What does patina stand for?**

1. Free software only. No snap, no proprietary defaults, no US cloud services as
   defaults. Proprietary agent tools are opt-in, never preselected.
2. Own the UI, own nothing that gets CVEs.
3. Data over code: themes, keybindings and package lists are data; scripts stay thin.
4. Every design choice must reduce the work for a one-person, part-time maintainer.
