# Install from stock Android

This page takes a Thor that still runs AYN's Android to the point where it can boot Asgard. It puts
[OpenABL](https://github.com/OpenHandheldCollective/OpenABL), an open boot menu, in place of AYN's bootloader. Then
[Install](Install) takes over from step 2, writing the SD card. Android stays on the Thor and keeps working.

> **Read this first.** If the bootloader ends up broken in both of its slots, the Thor shows nothing at power-on and the
> only way back is Qualcomm's emergency download mode (EDL) with AYN's factory firmware. The scripts below check every
> write, and you keep a copy of AYN's bootloader, but the risk isn't zero. 🧪 Going from stock straight to OpenABL with
> these scripts hasn't been done end to end yet; please [report](https://github.com/AsgardOperationSystem/asgardos/issues)
> how it went.

<a href="images/install-from-android-steps.png"><img src="images/install-from-android-steps.png" width="900" alt="The five steps: back up, copy off, flash OpenABL, hold Vol- at power-on, boot the card"></a>

## What you need

- An **AYN Thor Pro, Base or Max** on AYN's Android. The Thor Lite is a different chip and isn't supported.
- **No unlock and no root app.** AYN's own settings can run a script as root.
- A computer, to keep the backup and write the SD card.
- These files in the Thor's **Download** folder. The easiest way: open this page in **Chrome on the Thor** and tap each
  link; Chrome saves them to Download. If Chrome asks whether to keep a file, choose **Download**.

| File | What it does |
|---|---|
| [abl-backup.sh](https://raw.githubusercontent.com/wiki/AsgardOperationSystem/asgardos/files/abl-backup.sh) | Copies AYN's bootloader into `Download/abl-backup`. Reads only. |
| [abl-flash.sh](https://raw.githubusercontent.com/wiki/AsgardOperationSystem/asgardos/files/abl-flash.sh) | Writes OpenABL to both bootloader slots, checking each one. |
| [abl-check.sh](https://raw.githubusercontent.com/wiki/AsgardOperationSystem/asgardos/files/abl-check.sh) | Says what each slot holds. Reads only. |
| [abl-restore.sh](https://raw.githubusercontent.com/wiki/AsgardOperationSystem/asgardos/files/abl-restore.sh) | Puts your backup back: AYN's bootloader again. |
| [abl_signed-SM8550.elf](https://github.com/OpenHandheldCollective/OpenABL/releases/download/v1.2/abl_signed-SM8550.elf) | OpenABL v1.2 for the Thor, from OpenABL's releases. |

Keep the names exactly as they are: no `(1)` added by a second download. The flash script only accepts that exact
OpenABL file (it checks its SHA-256, `2a2808d1…0163`).

> Making the scripts yourself instead? AYN's script runner reads **one line at a time, at most 255 characters**, and
> each line runs on its own. Copy the files as they are, with Unix line endings; don't join or split lines.

## How to run a script as root

You'll do this three times, so here it is once.

1. Open **Settings** and scroll down to **Thor settings**.

   <a href="images/android-settings-thor.jpg"><img src="images/android-settings-thor.jpg" width="560" alt="Android Settings with Thor settings"></a>

2. Scroll to the very bottom of Thor settings and tap **Run script as Root**.

   <a href="images/android-run-script-row.jpg"><img src="images/android-run-script-row.jpg" width="560" alt="Run script as Root at the bottom of Thor settings"></a>

3. AYN warns you to run only scripts you trust. Tap **Select a script**.

   <a href="images/android-run-script-warning.jpg"><img src="images/android-run-script-warning.jpg" width="560" alt="AYN's warning, with Select a script"></a>

4. The file picker opens in **Download**. Tap the script.

   <a href="images/android-script-picker.jpg"><img src="images/android-script-picker.jpg" width="560" alt="The scripts in Download"></a>

5. Check the name in the question, then tap **Run**. A short **Run script completed.** message appears at the bottom.

   <a href="images/android-confirm-backup.jpg"><img src="images/android-confirm-backup.jpg" width="560" alt="You selected script abl-backup.sh, do you want to run it now?"></a>
   <a href="images/android-run-completed.jpg"><img src="images/android-run-completed.jpg" width="560" alt="Run script completed."></a>

Each script writes its result to a text file in **Download**. Open it with the **Files** app.

## 1. Back up the bootloader

Run **abl-backup.sh**. Then open **Files > Download > abl-backup**: it holds both bootloader slots (`abl_a.img`,
`abl_b.img`, 1 MB each), the parts that load them, and `sha256.txt`. `Download/abl-backup-result.txt` says
**Backup done**.

<a href="images/android-backup-folder.jpg"><img src="images/android-backup-folder.jpg" width="560" alt="The abl-backup folder in Files"></a>

## 2. Copy the backup off the Thor

1. Connect the Thor to your computer with a USB-C cable. Pull down the notification shade, tap the USB notification and
   choose **File transfer**.
2. Copy the whole **Download/abl-backup** folder to the computer.
3. On Linux or macOS, check it in that folder: `sha256sum -c sha256.txt` must say **OK** for every file.
4. Put a second copy somewhere else (a USB stick, cloud storage).

Don't go on until both copies exist: this backup is your way back to AYN's bootloader.

## 3. Put OpenABL on the Thor

Run **abl-flash.sh**. Check the name before you tap **Run**.

<a href="images/android-confirm-flash.jpg"><img src="images/android-confirm-flash.jpg" width="560" alt="You selected script abl-flash.sh, do you want to run it now?"></a>

Then open **Download/abl-flash-result.txt**:

| It says | What to do |
|---|---|
| `abl_a OK` and `abl_b OK` | Done: both slots hold OpenABL. Go on to step 4. |
| Anything else | **Don't restart.** Run **abl-restore.sh**, check `abl-restore-result.txt` says OK twice, then find the cause (usually a missing backup or a wrong `.elf`). |

The script writes slot B first, reads it back, and only then writes slot A. If the `.elf` or the backup is missing, it
writes nothing. Both slots must hold OpenABL: the Thor never falls back to the other slot by itself.

## 4. Open the OpenABL menu

Power the Thor off. Hold **Vol-** and press **Power**.

<a href="https://github.com/OpenHandheldCollective/OpenABL/blob/main/Docs/main-menu.png"><img src="https://github.com/OpenHandheldCollective/OpenABL/raw/main/Docs/main-menu.png" width="560" alt="The OpenABL menu"></a>

*OpenABL's menu, from OpenABL's documentation (GPL-3.0, Open Handheld Collective), shown on another handheld.*

| At power-on | What happens |
|---|---|
| Nothing held | Boots the **Boot mode** (Linux by default) from the **Boot source**. With no Linux found, the menu opens and says why. |
| **Vol-** | Opens the menu. |
| **Vol+** | Boots Android. |

In the menu, **Vol+ / Vol-** move and **Power** selects. If it asks for a **Device model**, choose the AYN Thor.
Prefer Android when you just press Power? Set **Boot mode** to *Android*; hold Vol- for the menu.

## 5. Install Asgard

Continue with [Install](Install) from **step 2, Write the card**. To boot it: **Boot source** to *SD card*, then
**Start**.

<a href="images/home-consoles.jpg"><img src="images/home-consoles.jpg" width="440" alt="Asgard Home"></a>

## Back to stock

1. Boot Android: hold **Vol+** at power-on.
2. Make sure **Download/abl-backup** still holds your backup (copy it back from the computer if not).
3. Run **abl-restore.sh**. It checks each image against `sha256.txt` before writing it.
4. Open **Download/abl-restore-result.txt**: `abl_a OK` and `abl_b OK` means the next start is AYN's bootloader,
   straight into Android. Anything else: don't restart; ask for help with your backup at hand.

**abl-check.sh** tells you at any time what's in the slots: `OpenABL` or `other` for each, in
`Download/abl-check-result.txt`.

## Good to know

- **Android system updates** can put AYN's bootloader back. If the OpenABL menu stops appearing after one, back up
  again (rename the old `abl-backup` folder first so you keep it) and run abl-flash.sh again.
- **Removing Asgard from internal storage:** the OpenABL menu's **Uninstall CFW** does it, and also **wipes Android's
  data**, after asking twice.
- **A blank screen at power-on** after step 3: try **Vol+** and **Vol-** at power-on. If nothing at all shows, see
  [Install > Recovery](Install#recovery).
- More on OpenABL: [its wiki](https://github.com/OpenHandheldCollective/OpenABL/wiki).
