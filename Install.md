# Installing Asgard OS

This guide takes a Thor as it comes from AYN, with Android, to Asgard running from an SD card. Android stays on the
Thor and keeps working: you choose which one starts. Coming from ROCKNIX? See [Migrate from ROCKNIX](Migrate-From-ROCKNIX).

> **Read this first.** Asgard boots through [OpenABL](https://github.com/OpenHandheldCollective/OpenABL), an open boot
> menu that replaces AYN's bootloader. If the bootloader ends up broken in both of its slots, the Thor shows nothing at
> power-on and the only way back is Qualcomm's emergency download mode (EDL) with AYN's factory firmware. The scripts
> below check every write and you keep a copy of AYN's bootloader, but the risk isn't zero. Read [Recovery](#recovery)
> before you start.

<a href="images/install-from-android-steps.png"><img src="images/install-from-android-steps.png" width="900" alt="Back up, copy off, flash OpenABL, hold Vol- at power-on, boot the card"></a>

## Which Thors

| Model | Status |
|---|---|
| AYN Thor Pro (SM8550) | Supported. |
| AYN Thor Base and Max (SM8550) | Same chip, expected to work. Please report what you find. |
| AYN Thor Lite | **Not supported.** It's a different chip (SM8250). |

## What you need

- A microSD card (U3/V30), big enough for your games. It is wiped.
- A computer, to keep a backup and write the card.
- The Asgard image and its checksum. The latest: **[AsgardOS-SM8550.aarch64-0.0.13.img.gz](https://github.com/AsgardOperationSystem/asgardos/releases/download/v0.0.13/AsgardOS-SM8550.aarch64-0.0.13.img.gz)** and
  [its .sha256](https://github.com/AsgardOperationSystem/asgardos/releases/download/v0.0.13/AsgardOS-SM8550.aarch64-0.0.13.img.gz.sha256). Older ones are on the [Releases page](https://github.com/AsgardOperationSystem/asgardos/releases).
- These files in the Thor's **Download** folder. The easiest way: open this page in **Chrome on the Thor** and tap each
  link; Chrome saves them in Download (if it asks, choose **Download**). Keep the names exactly as they are.

| File | What it does |
|---|---|
| [abl-backup.sh](https://raw.githubusercontent.com/wiki/AsgardOperationSystem/asgardos/files/abl-backup.sh) | Copies AYN's bootloader into `Download/abl-backup`. Reads only. |
| [abl-flash.sh](https://raw.githubusercontent.com/wiki/AsgardOperationSystem/asgardos/files/abl-flash.sh) | Writes OpenABL to both bootloader slots, checking each one. |
| [abl-check.sh](https://raw.githubusercontent.com/wiki/AsgardOperationSystem/asgardos/files/abl-check.sh) | Says what each slot holds. Reads only. |
| [abl-restore.sh](https://raw.githubusercontent.com/wiki/AsgardOperationSystem/asgardos/files/abl-restore.sh) | Puts your backup back: AYN's bootloader again. |
| [abl_signed-SM8550.elf](https://github.com/OpenHandheldCollective/OpenABL/releases/download/v1.2/abl_signed-SM8550.elf) | OpenABL v1.2 for the Thor. The flash script only accepts this exact file. |

No unlock and no root app: AYN's own settings run a script as root.

## How to run a script as root

You'll do this for each script.

1. Open **Settings** and scroll down to **Thor settings**.

   <a href="images/android-settings-thor.jpg"><img src="images/android-settings-thor.jpg" width="560" alt="Android Settings with Thor settings"></a>

2. Scroll to the very bottom of Thor settings and tap **Run script as Root**.

   <a href="images/android-run-script-row.jpg"><img src="images/android-run-script-row.jpg" width="560" alt="Run script as Root at the bottom of Thor settings"></a>

3. AYN warns you to run only scripts you trust. Tap **Select a script**.

   <a href="images/android-run-script-warning.jpg"><img src="images/android-run-script-warning.jpg" width="560" alt="AYN's warning, with Select a script"></a>

4. The file picker opens in **Download**. Tap the script.

   <a href="images/android-script-picker.jpg"><img src="images/android-script-picker.jpg" width="560" alt="The scripts in Download"></a>

5. Check the name in the question, then tap **Run**. **Run script completed.** appears at the bottom.

   <a href="images/android-confirm-backup.jpg"><img src="images/android-confirm-backup.jpg" width="560" alt="You selected script abl-backup.sh, do you want to run it now?"></a>

Each script writes its result to a text file in **Download**: open it with the **Files** app.

> Making the scripts yourself? AYN's runner reads one line at a time, at most 255 characters, and each line runs on
> its own. Use the files as they are, with Unix line endings.

## 1. Back up the bootloader

Run **abl-backup.sh**. **Files > Download > abl-backup** then holds both bootloader slots (`abl_a.img`, `abl_b.img`,
1 MB each), the parts that load them, and `sha256.txt`. `Download/abl-backup-result.txt` says **Backup done**.

<a href="images/android-backup-folder.jpg"><img src="images/android-backup-folder.jpg" width="560" alt="The abl-backup folder in Files"></a>

## 2. Copy the backup off the Thor

1. Connect the Thor to your computer with a USB-C cable. Pull down the notification shade, tap the USB notification and
   choose **File transfer**.
2. Copy the whole **Download/abl-backup** folder to the computer.
3. On Linux or macOS, check it in that folder: `sha256sum -c sha256.txt` must say **OK** for every file.
4. Keep a second copy somewhere else (a USB stick, cloud storage).

Don't go on until both copies exist: this backup is your way back to AYN's bootloader, and the first thing anyone
helping you will ask for.

## 3. Put OpenABL on the Thor

Run **abl-flash.sh**. Check the name before you tap **Run**.

<a href="images/android-confirm-flash.jpg"><img src="images/android-confirm-flash.jpg" width="560" alt="You selected script abl-flash.sh, do you want to run it now?"></a>

Then open **Download/abl-flash-result.txt**:

| It says | What to do |
|---|---|
| `abl_a OK` and `abl_b OK` | Done: both slots hold OpenABL. Go on. |
| Anything else | **Don't restart.** Run **abl-restore.sh**, check `abl-restore-result.txt` says OK twice, then look for the cause (usually a missing backup or a wrong `.elf`). |

The script writes slot B first, reads it back, and only then writes slot A. Without the backup or the exact `.elf`, it
writes nothing. 🧪 Going from stock straight to OpenABL with these scripts hasn't been done end to end yet; please
[report](https://github.com/AsgardOperationSystem/asgardos/issues) how it went.

## 4. Write the card

1. Check the download: `sha256sum -c AsgardOS-SM8550.aarch64-<version>.img.gz.sha256`.
2. Optional, and it saves typing on the Thor: put your Wi-Fi, SSH key and other settings on the card with
   [asgard.yml](Asgard-yml). Copy `asgard.yml` to the card's `ASGARDSD` partition after writing it, or on Linux run
   [`inject-config.sh`](https://github.com/AsgardOperationSystem/asgardos/blob/main/inject-config.sh)
   `<image>.img.gz asgard.yml` and write the `-configured.img` it makes (don't share that file: it holds your passwords).
3. Write the image with a tool such as [balenaEtcher](https://etcher.balena.io/), or
   `gunzip -c AsgardOS-SM8550.aarch64-<version>.img.gz | sudo dd of=/dev/<card> bs=4M conv=fsync status=progress`.
   Check `<card>` twice: `dd` overwrites whatever disk you name.

The card gets two partitions: `ASGARDSD` (boot files) and `STORAGESD` (settings, saves and games).

## 5. Boot the card

1. Put the card in the Thor while it's off.
2. Hold **Vol-** and press **Power**: the OpenABL menu opens. **Vol+ / Vol-** move, **Power** selects.

   <a href="images/openabl-menu.jpg"><img src="images/openabl-menu.jpg" width="560" alt="The OpenABL menu: Start Linux, and the Thor's chip, memory and model"></a>

   *OpenABL v1.2's menu, drawn by OpenABL's own simulator with a Thor's details.*

3. If it asks for a **Device model**, choose **AYN Thor**.

   <a href="images/openabl-device-model.jpg"><img src="images/openabl-device-model.jpg" width="560" alt="Device model: AYN Thor"></a>

4. Scroll down to **Boot source** and press **Power** until it says *SD card*. Then scroll up to **Start Linux**.

   <a href="images/openabl-boot-source-sd.jpg"><img src="images/openabl-boot-source-sd.jpg" width="560" alt="Boot source set to SD card"></a>

| At power-on | What happens |
|---|---|
| Nothing held | Boots the **Boot mode** (Linux by default) from the **Boot source**. With no Linux found, the menu opens and says why. |
| **Vol-** | Opens the menu. |
| **Vol+** | Boots Android. |

Prefer Android when you just press Power? Set **Boot mode** to *Android*, and hold Vol- when you want the menu.

The first boot grows the card's storage to fill the card and restarts once by itself. See [First boot](First-Boot).

<a href="images/home-consoles.jpg"><img src="images/home-consoles.jpg" width="440" alt="Asgard Home after the first boot"></a>
<a href="images/settings-network.jpg"><img src="images/settings-network.jpg" width="440" alt="Settings > Hardware > Network: Wi-Fi, SSH, Samba"></a>

### First things to do

- **Change the root password.** It's `asgardos` out of the box, and SSH, Samba and Syncthing use it. Run
  `setrootpass <new password>` over SSH, or set it in [asgard.yml](Asgard-yml).
- **Wi-Fi and SSH are off** on a fresh card: turn them on in **Settings > Hardware > Network**. See
  [Network and remote access](Network-and-Remote-Access).
- **Gyro:** it needs files from the Thor's Android partitions that Asgard can't ship. See [Gyro](Gyro).

## 6. Optional: install to internal storage

Running from internal storage boots and loads games faster (see [Storage and files](Storage-and-Files)). It **resets
Android's user data, like a factory reset**: apps, their data and internal-storage files. Android itself stays. Back
up what you keep in Android first.

1. Boot Asgard from the card.
2. Over SSH, run `installtointernal`. In a non-interactive shell, run `. /etc/profile` first.
3. Answer its prompts: how much space Android keeps (at least 8 GB spare), and whether to copy the card's `/storage`
   (settings and saves, not ROMs).
4. Power off, take the card out, and boot. Set **Boot source** to *Internal* or *Auto* in the OpenABL menu.

The internal install uses its own partitions, `ASGARDOS` and `STORAGE`, so the card stays a separate system you can
still boot. With *Auto*, internal storage is tried first.

## Updating

From 0.0.2 the Thor downloads and installs updates by itself: see [Updates](Updates). By hand:

<a href="images/settings-about.jpg"><img src="images/settings-about.jpg" width="560" alt="Settings > About, where Install update appears"></a>

1. Download the update, `AsgardOS-SM8550.aarch64-<version>.tar` and its `.sha256`, from the
   [Releases page](https://github.com/AsgardOperationSystem/asgardos/releases).
2. Copy both to the Samba share `update` (`/storage/.update`), or `scp` them there. Samba is off by default: turn it on
   in **Settings > Hardware > Network > Samba**.
3. Restart, or open **Settings > About** and choose **Install update**. It asks first, then restarts.

An update keeps your saves, ROMs and settings, stays where it was installed (card or internal), and never writes the
bootloader.

## Recovery

From mildest to worst:

<a href="images/openabl-no-linux.jpg"><img src="images/openabl-no-linux.jpg" width="480" alt="Couldn't boot Linux: no bootable image on the selected boot source"></a>

1. **Asgard doesn't start, or you want Android:** hold **Vol+** at power-on for Android, or **Vol-** for the OpenABL
   menu (change Boot mode or Boot source, or try **Boot other slot**).
2. **Remove Asgard from internal storage:** the OpenABL menu's **Uninstall CFW**. It also **wipes Android's data**,
   after asking twice.

   <a href="images/openabl-uninstall.jpg"><img src="images/openabl-uninstall.jpg" width="440" alt="Uninstall CFW? lists the partitions it erases"></a>
   <a href="images/openabl-uninstall-final.jpg"><img src="images/openabl-uninstall-final.jpg" width="440" alt="Erase for good? Android's data is wiped too"></a>
3. **Back to AYN's bootloader:** boot Android (Vol+), make sure **Download/abl-backup** holds your backup, and run
   **abl-restore.sh**. It checks each image against `sha256.txt` before writing it. **Download/abl-restore-result.txt**
   must say `abl_a OK` and `abl_b OK`; anything else, don't restart and ask for help with your backup at hand.
   **abl-check.sh** says at any time what's in the slots (`OpenABL` or `other`).
4. **Nothing reaches a menu** (bad bootloader in both slots): only Qualcomm's emergency download mode (EDL, USB ID
   `05c6:9008`) can recover the Thor, with AYN's factory firmware (a QFIL "flat build") and a tool such as
   [qdl](https://github.com/linux-msm/qdl) or [bkerler/edl](https://github.com/bkerler/edl). Asgard can't distribute
   AYN's firmware: ask AYN support for it.

**Android system updates** can put AYN's bootloader back. If the OpenABL menu stops appearing after one, back up again
(rename the old `abl-backup` folder first so you keep it) and run abl-flash.sh again.

### `updateabl`

Asgard ships `updateabl` to rewrite OpenABL from a running Asgard; you don't need it to install. It runs only on a Thor,
checks the image's checksum, backs up both slots to `/storage/.config/asgard/abl-backup/` (copy that folder off the
Thor), asks you to type `flash`, then writes and verifies one slot at a time. Use it only when a release note tells you
to.

## Reporting a problem

Say which Thor model you have, which image date, and whether Asgard runs from the card or from internal storage.
Include `/storage/.config/thor/` (event log and crash reports) if it boots. See
[Troubleshooting and logs](Troubleshooting-and-Logs). More on OpenABL itself:
[its wiki](https://github.com/OpenHandheldCollective/OpenABL/wiki).
