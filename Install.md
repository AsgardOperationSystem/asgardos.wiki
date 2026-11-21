# Installing Asgard OS

> **Experimental.** Putting any Linux on a Thor means replacing its bootloader. If that goes wrong in both slots, the only way back is Qualcomm's emergency download mode
> (EDL) with AYN's factory firmware, which Asgard can't give you. Read the whole page, and [Recovery](#recovery) in
> particular, before you start.

<a href="images/install-steps.png"><img src="images/install-steps.png" width="900" alt="Install in four steps: get OpenABL, write the card, boot the card, optionally install to internal storage"></a>

## Which Thors

| Model | Status |
|---|---|
| AYN Thor Pro (SM8550) | Supported. |
| AYN Thor Base and Max (SM8550) | Untested. Same SoC, so expected to work. Please report what you find. |
| AYN Thor Lite | **Not supported.** It's a different SoC (SM8250). |

## What you need

- A microSD card (U3/V30), big enough for your games. It is wiped.
- The image, `AsgardOS-SM8550.aarch64-<date>.img.gz`, and its `.sha256`, from the
  [Releases page](https://github.com/AsgardOperationSystem/asgardos/releases).
- A computer to write the card.
- A backup of what you keep in Android: saves, emulator settings, and files on internal storage. Step 4 resets
  Android's user data.

## 1. Get OpenABL on the Thor

Asgard boots through [OpenABL](https://github.com/OpenHandheldCollective/OpenABL), an open-source boot menu that
replaces the Thor's bootloader (ABL). Asgard has no installer of its own for this step. Install OpenABL first, from
OpenABL's own instructions or [ROCKNIX's Thor page](https://rocknix.org/devices/ayn/thor-sm8550/), and then come back.

- **You already run ROCKNIX on OpenABL:** nothing to do. Holding Vol- at power-on opens the OpenABL menu.
- **You run ROCKNIX's older bootloader** (not OpenABL): it can't boot Asgard. Move to OpenABL first, following
  ROCKNIX's or OpenABL's instructions.
- **Your Thor is stock Android:** follow [Install from stock Android](Install-From-Android), step by step, with
  pictures. Whatever you follow, **back up both stock ABL slots (`abl_a`, `abl_b`) first and copy the backup off the
  Thor.** That copy is how you get back to stock later, and it's the first thing anyone helping you recover will ask
  for.

Asgard is made for OpenABL v1.2.

## 2. Write the card

1. Check the download: `sha256sum -c AsgardOS-SM8550.aarch64-<date>.img.gz.sha256`.
2. Optional, but it saves typing on the Thor: put your Wi-Fi, SSH key and other personal settings on the image with
   [asgard.yml](Asgard-yml). On a Linux PC,
   [`inject-config.sh`](https://github.com/AsgardOperationSystem/asgardos/blob/main/inject-config.sh)
   `<image>.img.gz asgard.yml` writes `<image>-configured.img`. Write that file in the next step instead, and don't
   share it: it holds your passwords. You can also copy `asgard.yml` to the card's FAT partition (`ASGARDSD`) after
   writing it.
3. Write the image to the card with a tool such as balenaEtcher, or
   `gunzip -c AsgardOS-SM8550.aarch64-<date>.img.gz | sudo dd of=/dev/<card> bs=4M conv=fsync status=progress`.
   Check `<card>` twice: `dd` overwrites whatever disk you name.

The card gets two partitions: `ASGARDSD` (FAT, the boot files) and `STORAGESD` (your settings, saves and games). An
install on internal storage uses different names, `ASGARDOS` and `STORAGE`. That's on purpose: a card and an internal
install can be on the same Thor, and each one boots its own partitions and never mounts the other's.

## 3. Boot from the card

<a href="https://github.com/OpenHandheldCollective/OpenABL/blob/main/Docs/main-menu.png"><img src="https://github.com/OpenHandheldCollective/OpenABL/raw/main/Docs/main-menu.png" width="560" alt="The OpenABL menu (OpenABL documentation, GPL-3.0, shown on another handheld)"></a>

1. Put the card in the Thor while it's off.
2. Hold **Vol-** while powering on to open the OpenABL menu.
3. Set **Boot mode** to *Linux* and **Boot source** to *SD card* (or *Auto*, which tries internal storage first), then
   boot.

The first boot grows the card's storage partition to fill the card and restarts once on its own. See
[First boot](First-Boot) for what happens and what to set up first.

To get back to Android, hold **Vol+** at power-on, or set Boot mode to *Android* in the same menu.

> If your card doesn't boot, or boots the internal install instead of itself, report it.

With *Auto*, a Thor that also has Asgard on internal storage boots that one first. Choose *SD card* to boot the card.

### First things to do

<a href="images/home-consoles.jpg"><img src="images/home-consoles.jpg" width="440" alt="Asgard Home after the first boot"></a>
<a href="images/settings-network.jpg"><img src="images/settings-network.jpg" width="440" alt="Settings > Hardware > Network: Wi-Fi, SSH, Samba"></a>

- **Change the root password.** It's `asgardos` out of the box, and SSH, Samba and Syncthing use it. Run
  `setrootpass <new password>` over SSH, or set it in [asgard.yml](Asgard-yml).
- **Wi-Fi and SSH are off** on a fresh card. Turn them on in Settings, or with `asgard.yml`. See
  [First boot](First-Boot).
- **Gyro:** it needs files from the Thor's Android partitions that Asgard can't ship. See [Gyro](Gyro).

## 4. Optional: install to internal storage

Running from internal storage is faster to boot and update, and games load faster (see
[Storage and files](Storage-and-Files)). It **resets Android's user data, like a factory reset**: apps, their data and
internal-storage files. Android itself stays.

1. Boot Asgard from the card (step 3). `installtointernal` refuses to run from an internal install.
2. Over SSH, run `installtointernal`. In a non-interactive shell, run `. /etc/profile` first.
3. Answer its prompts: how much space Android's user data keeps (it needs at least 8 GB spare), and whether to copy
   the card's `/storage` (settings and saves, not ROMs).
4. Power off, take the card out, and boot. Set Boot source to *Internal* or *Auto* in the OpenABL menu.

The internal install gets its own partitions, `ASGARDOS` and `STORAGE`, and its boot entry is pointed at them. The
card stays a separate system you can boot from the OpenABL menu.

If Linux is already on internal storage, `installtointernal` asks before it wipes those partitions, and whether to keep
Android's user data as it is.

## Updating

<a href="images/settings-about.jpg"><img src="images/settings-about.jpg" width="560" alt="Settings > About, where Install update appears"></a>

1. Download the update, `AsgardOS-SM8550.aarch64-<date>.tar` with its `.sha256`, from the
   [Releases page](https://github.com/AsgardOperationSystem/asgardos/releases).
2. Copy both to the Samba share `update` (`/storage/.update`). Samba is off by default: turn it on in Settings >
   Hardware > Network > **Samba** (see [Network and remote access](Network-and-Remote-Access)). Over SSH, `scp` to
   `/storage/.update/` works too.
3. Reboot, or open Settings > About and choose **Install update**. It asks first, then restarts.

The update installs on the next boot and keeps your saves, ROMs and settings. A card stays a card and an internal
install stays internal: an update keeps the partitions each one already boots from. An update never writes the
bootloader.

## Recovery

From mildest to worst:

1. **Asgard doesn't start, or you want Android:** hold Vol- at power-on for the OpenABL menu. Switch Boot mode to
   *Android*, change Boot source, or try **Boot other slot**.
2. **Remove Asgard from internal storage:** OpenABL's menu has **Uninstall CFW**. Read its confirmation screens
   carefully: OpenABL's notes say it also wipes Android's data.
3. **Put the stock bootloader back:** write your stock `abl_a`/`abl_b` backup from step 1 back to both slots, using the
   same tool you flashed with (as root from Android, or with `fastboot flash`). Without that backup, use AYN's
   firmware (next item).
4. **Nothing reaches a menu** (bad bootloader in both slots): only Qualcomm's emergency download mode (EDL, USB ID
   `05c6:9008`) can recover the Thor, with AYN's factory firmware (a QFIL "flat build") and a tool such as
   [qdl](https://github.com/linux-msm/qdl) or [bkerler/edl](https://github.com/bkerler/edl). Asgard can't distribute
   AYN's firmware. Ask AYN support for it.

### `updateabl`

Asgard ships `updateabl` to rewrite OpenABL from a running Asgard. You don't need it to install. It runs only on a
Thor, checks the image's checksum, backs up both slots to `/storage/.config/asgard/abl-backup/` (copy that folder off
the Thor), asks you to type `flash`, then writes and verifies one slot at a time
([SPEC UPD-6](https://github.com/AsgardOperationSystem/asgardos/blob/main/SPEC.md)). Use it only when a release note
tells you to.

## Reporting a problem

Say which Thor model you have, which image date, how you installed OpenABL, and whether Asgard runs from the card or
from internal storage. Include `/storage/.config/thor/` (event log and crash reports) if it boots. See
[Troubleshooting and logs](Troubleshooting-and-Logs).
