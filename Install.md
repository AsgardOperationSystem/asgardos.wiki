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

Asgard boots through [OpenABL](https://github.com/OpenHandheldCollective/OpenABL), an open boot menu that replaces the
Thor's bootloader. Asgard is made for OpenABL v1.2.

- **You already run ROCKNIX on OpenABL:** nothing to do. Holding Vol- at power-on opens the OpenABL menu. Go to step 2.
- **You run ROCKNIX's older bootloader** (not OpenABL): move to OpenABL first, with ROCKNIX's or OpenABL's
  instructions.
- **Your Thor is stock Android:** follow the steps below. Every detail, and how to go back to stock, is in
  [Install from stock Android](Install-From-Android).

<a href="images/install-from-android-steps.png"><img src="images/install-from-android-steps.png" width="900" alt="Back up, copy off, flash OpenABL, hold Vol- at power-on, boot the card"></a>

### Get the files

Open this page in **Chrome on the Thor** and tap each link. Chrome saves them in **Download**; if it asks, choose
**Download**. Keep the names as they are.

| File | What it does |
|---|---|
| [abl-backup.sh](https://raw.githubusercontent.com/wiki/AsgardOperationSystem/asgardos/files/abl-backup.sh) | Copies AYN's bootloader into `Download/abl-backup`. Reads only. |
| [abl-flash.sh](https://raw.githubusercontent.com/wiki/AsgardOperationSystem/asgardos/files/abl-flash.sh) | Writes OpenABL to both slots, checking each one. |
| [abl-restore.sh](https://raw.githubusercontent.com/wiki/AsgardOperationSystem/asgardos/files/abl-restore.sh) | Puts your backup back, to return to stock. |
| [abl_signed-SM8550.elf](https://github.com/OpenHandheldCollective/OpenABL/releases/download/v1.2/abl_signed-SM8550.elf) | OpenABL v1.2 for the Thor. |

### Run a script as root

AYN's settings run a script as root, no unlock needed. Same steps for every script:

1. **Settings > Thor settings**.

   <a href="images/android-settings-thor.jpg"><img src="images/android-settings-thor.jpg" width="560" alt="Android Settings with Thor settings"></a>

2. At the very bottom: **Run script as Root**.

   <a href="images/android-run-script-row.jpg"><img src="images/android-run-script-row.jpg" width="560" alt="Run script as Root at the bottom of Thor settings"></a>

3. **Select a script**.

   <a href="images/android-run-script-warning.jpg"><img src="images/android-run-script-warning.jpg" width="560" alt="AYN's warning, with Select a script"></a>

4. Tap the script in **Download**.

   <a href="images/android-script-picker.jpg"><img src="images/android-script-picker.jpg" width="560" alt="The scripts in Download"></a>

5. Check the name, then **Run**. **Run script completed.** appears at the bottom.

   <a href="images/android-confirm-backup.jpg"><img src="images/android-confirm-backup.jpg" width="560" alt="You selected script abl-backup.sh, do you want to run it now?"></a>

### Back up, then flash

1. Run **abl-backup.sh**. **Files > Download > abl-backup** now holds `abl_a.img` and `abl_b.img` (1 MB each).

   <a href="images/android-backup-folder.jpg"><img src="images/android-backup-folder.jpg" width="560" alt="The abl-backup folder in Files"></a>

2. **Copy the `abl-backup` folder to your computer** (USB cable, **File transfer**) and keep a second copy. It's your
   way back to stock, and the first thing anyone helping you will ask for.
3. Run **abl-flash.sh**.

   <a href="images/android-confirm-flash.jpg"><img src="images/android-confirm-flash.jpg" width="560" alt="You selected script abl-flash.sh, do you want to run it now?"></a>

4. Open **Download/abl-flash-result.txt**. `abl_a OK` and `abl_b OK`: done. Anything else: **don't restart**; run
   **abl-restore.sh** and see [Install from stock Android](Install-From-Android#3-put-openabl-on-the-thor).
5. Power off, then hold **Vol-** and press **Power**: the OpenABL menu opens. If it asks for a **Device model**,
   choose the AYN Thor.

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

*OpenABL's menu as pictured in OpenABL's own documentation (GPL-3.0), taken on a Retroid Pocket 5 with an older
version: on the Thor, the right-hand panel shows the Thor's own chip (SM8550), memory and model.*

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
