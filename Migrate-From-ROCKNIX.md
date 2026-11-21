# Migrate from ROCKNIX

Asgard is a fork of [ROCKNIX](https://rocknix.org) made only for the AYN Thor. If your Thor runs ROCKNIX, most of what
you have carries over: the ROM folders, BIOS files and RetroArch saves are in the same places. This page covers what
changes and how to switch.

<a href="images/migrate-paths.png"><img src="images/migrate-paths.png" width="900" alt="Three paths: A try Asgard from a card, B replace ROCKNIX on internal storage, C move from ROCKNIX's older bootloader to OpenABL first"></a>

## What's different

<a href="images/home-consoles.jpg"><img src="images/home-consoles.jpg" width="440" alt="Asgard Home in place of EmulationStation"></a>
<a href="images/settings-hardware.jpg"><img src="images/settings-hardware.jpg" width="440" alt="Asgard's Settings"></a>

| In ROCKNIX | In Asgard |
|---|---|
| EmulationStation | [Asgard Home](Home-Screen), made for both screens. EmulationStation isn't in the image. |
| ROCKNIX's settings menus | Asgard's [Settings](Settings-Overview), in Home (Start button). |
| Root password `rocknix` | Root password `asgardos`. Change it with `setrootpass` or [asgard.yml](Asgard-yml). |
| Wi-Fi and keys set on the device | The same, or once for every install in [asgard.yml](Asgard-yml). |
| Updates may rewrite the bootloader | Asgard's updates never touch the bootloader. |
| Many devices | The Thor only. |

The systems ROCKNIX has are still there (PICO-8 aside), with the same ROM folder names. See [Supported emulators](Supported-Emulators).

## What carries over

| What | Where (same as ROCKNIX) |
|---|---|
| ROMs | `/storage/roms/<system>` |
| BIOS files | `/storage/roms/bios` |
| RetroArch saves | `/storage/.config/retroarch/saves` |
| Screenshots | `/storage/roms/screenshots` |
| A games-only SD card | Used as it is: Asgard mounts it at `/storage/roms`. |

Not carried over: **scraped art and game details**. Asgard Home reads ES-DE's layout (`/storage/ES-DE/gamelists` and
`/storage/ES-DE/downloaded_media`); scrape again from Home (see [Library and games](Library-and-Games)). Copy other
emulators' settings and saves by hand if you need them; copying ROCKNIX's whole `.config` over Asgard's isn't
supported.

## First: which bootloader?

Asgard boots only through **OpenABL**. Hold **Vol-** while powering on:

<a href="images/openabl-menu.jpg"><img src="images/openabl-menu.jpg" width="480" alt="The OpenABL menu"></a>

*OpenABL v1.2's menu, drawn by OpenABL's own simulator with a Thor's details.*

- **The OpenABL menu opens** (an *OpenABL* title, **Boot mode** and **Boot source** settings): go to path A or B.
- **ROCKNIX's older menu opens** (*Switch boot mode*, *Set Device Model*), or no menu at all: go to path C first.

## A: try Asgard from a card, keep ROCKNIX

1. Back up ROCKNIX's `/storage` to a computer first (Samba share or `scp`): at least `roms`, `.config` and your saves.
2. Write the Asgard image to a **second** SD card: [Install, step 4](Install#4-write-the-card).
3. Boot it from the OpenABL menu: **Boot source** *SD card*, then **Start**.

   <a href="images/openabl-boot-source-sd.jpg"><img src="images/openabl-boot-source-sd.jpg" width="480" alt="Boot source set to SD card"></a> **Boot source** *Internal* goes back to
   ROCKNIX.

> 🧪 With Linux on internal storage, Asgard on a card can take ROCKNIX's internal `STORAGE` partition as its game
> storage: it mounts it at `/storage/roms` and creates a `roms` folder there. Nothing is deleted, but that's why step 1
> comes first. If you keep games on a separate games-only card, put that one in instead.

## B: replace ROCKNIX on internal storage

1. Back up ROCKNIX's `/storage` to a computer: `roms` (with `bios`), `.config/retroarch/saves`, and anything else you
   keep. **This step is what you keep: the next steps wipe ROCKNIX's partitions.**
2. Write the Asgard image to an SD card and boot it (path A, steps 2 and 3).
3. Over SSH, run `installtointernal` and answer:
   - *Linux has been detected on internal storage already. Do you wish to wipe these partitions?* **y**
   - *Preserve the existing Android userdata partition?* **Y** keeps Android as it is.
   - *Copy existing /storage to new STORAGE?* copies the card's settings and saves, not its ROMs.
4. Power off, take the card out, and boot. In the OpenABL menu, **Boot source** *Internal* or *Auto*.
5. Copy your ROMs, BIOS files and saves back: to the Samba share or with `scp`, into the same folders as before.

Details on `installtointernal`: [Install, step 6](Install#6-optional-install-to-internal-storage).

## C: from ROCKNIX's older bootloader

ROCKNIX's older bootloader can't start Asgard. Move to OpenABL first, either way:

- **ROCKNIX's own steps:** ROCKNIX's [Thor page](https://rocknix.org/devices/ayn/thor-sm8550/) installs OpenABL from
  Android with scripts on its image.
- **Asgard's steps:** boot Android (it's still on the Thor) and follow [Install, steps 1 to 3](Install#1-back-up-the-bootloader).
  The backup you make then holds ROCKNIX's bootloader, not AYN's: keep any older backup of AYN's own.

Then hold **Vol-** at power-on: the OpenABL menu opens and ROCKNIX on internal storage still boots from it
(**Boot source** *Internal*). Continue with path A or B.

## Going back to ROCKNIX

- **Path A:** take the card out, or set **Boot source** to *Internal*.
- **Path B:** write the ROCKNIX image to a card and use ROCKNIX's own install steps; your backup from step 1 has your
  games and saves.
