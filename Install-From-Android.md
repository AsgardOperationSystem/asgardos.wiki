# Install from stock Android

This page takes a Thor that still runs AYN's Android, with AYN's own bootloader, to the point where it can boot Asgard:
it puts [OpenABL](https://github.com/OpenHandheldCollective/OpenABL) on the Thor, and says how to go back to stock.
Then [Install](Install) takes over from step 2, writing the card.

> **Read this first.** OpenABL replaces the Thor's bootloader (ABL). If both copies of it end up broken, the Thor shows
> nothing at power-on and the only way back is Qualcomm's emergency download mode (EDL) with AYN's factory firmware,
> which neither Asgard nor AYN publishes. The steps below check every write before the next one, and you keep a copy of
> the stock bootloader off the Thor, but the risk isn't zero.

> **How sure we are 🧪:** each step below was done on our Thor, but not this exact sequence. Our Thor went from stock to
> ROCKNIX's bootloader from Android with the same method (AYN's Run Script, `dd`, both slots), and later to OpenABL
> v1.2 from Linux. A stock Thor going straight to OpenABL with these commands hasn't been tried yet. If you do it,
> please [report](https://github.com/AsgardOperationSystem/asgardos/issues) how it went.

<a href="images/install-from-android-steps.png"><img src="images/install-from-android-steps.png" width="900" alt="The five steps: back up, copy off, flash OpenABL, hold Vol- at power-on, boot the card"></a>

Android stays on the Thor and keeps working: OpenABL boots it when you hold **Vol+** at power-on, or when its Boot mode
is set to *Android*. Your Android apps and data aren't touched by these steps.

## What you need

- An **AYN Thor Pro, Base or Max** (SM8550) on AYN's Android. Ours ran firmware `Thor_V1.0.0.377_20260206`
  (Android 13). The Thor Lite is a different chip and isn't supported.
- **No unlock and no Magisk.** AYN's Android has its own way to run a script as root: **AYN Settings > Run Script**.
- A **computer**, to keep the backup and write the SD card, and a USB-C cable to copy files.
- **OpenABL v1.2 for SM8550**, from
  [OpenABL's releases](https://github.com/OpenHandheldCollective/OpenABL/releases/tag/v1.2): the file
  `abl_signed-SM8550.elf` (532,480 bytes). Its SHA-256 is
  `2a2808d12f2d494ddd2c39093bbffa90bc43402050be1a87baf6a4c37c830163`, the same build our Thor runs. The commands below
  check it and refuse any other file.
- The Asgard image and a microSD card, for afterwards (see [Install](Install)).

## About Run Script

**Run Script** runs a file as root, **one line at a time**. A command split across lines breaks, so every command on
this page is a single line. Make each one a small text file on your computer (for example `abl-backup.sh`), copy it to
the Thor's **Download** folder over USB, then in **AYN Settings > Run Script** pick that file.

Run Script doesn't show output, so each command writes what happened to a text file in **Download**: open it in a file
manager on the Thor, or copy it to the computer.

## 1. Back up the bootloader

Save this as `abl-backup.sh` and run it with Run Script:

```
mkdir -p /sdcard/Download/abl-backup && cd /sdcard/Download/abl-backup && for p in abl_a abl_b xbl_a xbl_b xbl_config_a xbl_config_b uefi_a uefi_b; do [ -e /dev/block/by-name/$p ] && dd if=/dev/block/by-name/$p of=$p.img bs=1M; done; sha256sum *.img > sha256.txt; getprop ro.boot.slot_suffix > slot.txt; getprop ro.build.display.id > firmware.txt
```

It copies both bootloader slots (`abl_a`, `abl_b`), and the parts that load them (`xbl`, `xbl_config`, `uefi`), into
**Download/abl-backup**, with their checksums. Only `abl_a` and `abl_b` are needed to go back to stock; the rest is for
whoever helps you if something goes badly wrong.

## 2. Copy the backup off the Thor

1. Copy the whole **Download/abl-backup** folder to your computer over USB.
2. Check it there: `abl_a.img` and `abl_b.img` are 1 MB each (1,048,576 bytes), not empty, and on Linux or macOS
   `sha256sum -c sha256.txt` (or `shasum -a 256 -c sha256.txt`) in that folder says **OK** for every file.
3. Put a second copy somewhere other than that computer (a USB stick, cloud storage).

Don't go on until both copies exist. This backup is the only way back to AYN's bootloader without EDL.

## 3. Put OpenABL on the Thor

1. Copy `abl_signed-SM8550.elf` into the Thor's **Download** folder (not into `abl-backup`).
2. Save this as `abl-flash.sh` and run it with Run Script:

```
cd /sdcard/Download && E=abl_signed-SM8550.elf && S=2a2808d12f2d494ddd2c39093bbffa90bc43402050be1a87baf6a4c37c830163 && [ "$(sha256sum $E | cut -d' ' -f1)" = "$S" ] && [ -s abl-backup/abl_a.img ] && [ -s abl-backup/abl_b.img ] && dd if=$E of=/dev/block/by-name/abl_b bs=1M && sync && [ "$(head -c 532480 /dev/block/by-name/abl_b | sha256sum | cut -d' ' -f1)" = "$S" ] && dd if=$E of=/dev/block/by-name/abl_a bs=1M && sync && [ "$(head -c 532480 /dev/block/by-name/abl_a | sha256sum | cut -d' ' -f1)" = "$S" ] && echo "OK: both slots hold OpenABL v1.2" > abl-flash-result.txt || echo "STOPPED: do not restart, read the guide" > abl-flash-result.txt
```

3. Open **Download/abl-flash-result.txt**.

| It says | What it means | What to do |
|---|---|---|
| `OK: both slots hold OpenABL v1.2` | Both slots were written and read back correctly. | Go on to step 4. |
| `STOPPED…` | Something didn't match, and the command stopped there: a wrong or damaged `.elf`, a missing backup, or a slot that didn't read back right. | **Don't restart the Thor.** Run the restore command in [Back to stock](#back-to-stock), check it says OK, then look for the cause before trying again. |

The command writes slot `abl_b` first, reads it back, and only then writes `abl_a`. Both slots must hold OpenABL: the
Thor never falls back to the other slot by itself.

## 4. Open the OpenABL menu

Power the Thor off. Hold **Vol-** and press **Power**: the OpenABL menu opens.

<a href="https://github.com/OpenHandheldCollective/OpenABL/blob/main/Docs/main-menu.png"><img src="https://github.com/OpenHandheldCollective/OpenABL/raw/main/Docs/main-menu.png" width="640" alt="The OpenABL menu"></a>

*OpenABL's main menu, from OpenABL's own documentation (GPL-3.0, Open Handheld Collective). It was taken on another
handheld, so the right-hand panel names a different chip and model; the Thor's says SM8550 and AYN Thor.*

| At power-on | What happens |
|---|---|
| Nothing held | Boots the chosen **Boot mode** (Linux by default) from the **Boot source**. With no Linux found it opens the menu and says why. |
| **Vol-** | Opens the menu. |
| **Vol+** | Boots Android (when Boot mode is Linux). |

In the menu, **Vol+ / Vol-** move and **Power** selects. If it asks for a **Device model**, choose the AYN Thor.
**Device info** shows the OpenABL version: it should say 1.2.

If you want the Thor to start Android when you just press Power, set **Boot mode** to *Android* and hold **Vol-** when
you want the menu. Either way, nothing else changes in Android.

## 5. Install Asgard

Continue with [Install](Install) from **step 2, Write the card**. Booting the card is the same menu: **Boot source** to
*SD card*, then **Start**.

<a href="images/home-consoles.jpg"><img src="images/home-consoles.jpg" width="440" alt="Asgard Home after the first boot"></a>

## Back to stock

This writes the backup from step 1 back into both slots. Android is still reachable: hold **Vol+** at power-on.

1. Make sure **Download/abl-backup** on the Thor still holds `abl_a.img`, `abl_b.img` and `sha256.txt` (copy them back
   from your computer if not).
2. Save this as `abl-restore.sh` and run it with Run Script:

```
cd /sdcard/Download/abl-backup && grep ' abl_[ab].img' sha256.txt | sha256sum -c && dd if=abl_b.img of=/dev/block/by-name/abl_b bs=1M && dd if=abl_a.img of=/dev/block/by-name/abl_a bs=1M && sync && grep ' abl_[ab].img' sha256.txt | sed 's| abl_\(.\).img| /dev/block/by-name/abl_\1|' | sha256sum -c && echo "OK: stock bootloader restored" > ../abl-restore-result.txt || echo "FAILED: do not restart" > ../abl-restore-result.txt
```

3. Open **Download/abl-restore-result.txt**. If it says OK, the next restart boots AYN's bootloader straight into Android.
   If it says FAILED, don't restart: ask for help first, with the backup at hand.

If an Asgard install is on internal storage, remove it first from the OpenABL menu with **Uninstall CFW**, if you want
that space back. That option also **wipes Android's data**, after asking twice.

## Good to know

- **Android system updates:** an AYN update can put AYN's bootloader back. If the OpenABL menu stops appearing after an
  update, back up again (step 1, into a new folder so the old backup stays) and run step 3 again.
- **The SD card and Android:** an Asgard card doesn't change anything in Android. Take it out and Android works as before.
- **A blank screen at power-on** after step 3 means the bootloader didn't load. Try **Vol+** and **Vol-** at power-on
  first. If nothing at all shows, that's the EDL case: see [Install > Recovery](Install#recovery) and
  [open an issue](https://github.com/AsgardOperationSystem/asgardos/issues) with your backup at hand.
- More on OpenABL itself: [its wiki](https://github.com/OpenHandheldCollective/OpenABL/wiki).
