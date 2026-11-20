# Storage and files

Asgard keeps everything that's yours, such as games, saves and settings, under `/storage`, and the system itself
read-only. This page covers where games go, how a microSD card with games is used, how to check free space on the
Thor, and how to copy, move and delete files without a PC using the Files tool.

## Where games go

Games go in `/storage/roms`, one folder per system, named as in the
[supported emulators list](https://github.com/AsgardOperationSystem/asgardos/blob/main/docs/supported-emulators.md)
(its "Games Path" column). A few examples:

| System | Folder |
|---|---|
| Game Boy / Color | `roms/gb` |
| Game Boy Advance | `roms/gba` |
| Nintendo DS | `roms/nds` |
| Nintendo 3DS | `roms/3ds` |
| GameCube | `roms/gamecube` |
| Switch | `roms/switch` |
| PlayStation | `roms/psx` |
| PlayStation 2 | `roms/ps2` |
| PSP | `roms/psp` |

BIOS and firmware files go in `/storage/roms/bios`.

Ways to get games there:

- **Samba:** the `games-roms` share. See [Network and remote access](Network-and-Remote-Access#how-to-use-samba-file-shares).
- **USB cable:** set Settings > Hardware > Network > **USB connection** to *File transfer*. Your PC sees a **Roms**
  folder.
- **SSH:** `scp` or `rsync` to `root@<thor-ip>:/storage/roms/<system>/`.
- **A card from your PC:** copy them to a games card, then use the Files tool to copy them over, or play them from the
  card (next section).

If a new game doesn't show up in Home, use Settings > Library > **Rescan library**. More on the library:
[Library and games](Library-and-Games).

## Where `/storage/roms` really is

`/storage/roms` is a doorway to one of two folders:

| Folder | What it is |
|---|---|
| `/storage/games-internal/roms` | On Asgard's own storage partition |
| `/storage/games-external/roms` | On a separate games card, when one is found at boot |

At every boot Asgard looks for a games card. If it finds one, the card is mounted at `/storage/games-external`, and
`/storage/roms` shows the card's `roms` folder. If not, `/storage/roms` shows `games-internal/roms`. Only one of them is
in `/storage/roms` at a time: games left in the other one are still there, but Home doesn't see them until you move
them.

### Using a games card

This is for Asgard installed on internal storage, with a second microSD card for games.

- Format the card on your PC as exFAT, FAT32, ext4, btrfs or NTFS. Cards of 8 GB or less are ignored.
- Insert it with the Thor off. Asgard looks for it at boot.
- Asgard makes a `roms` folder on it if there isn't one. Put the system folders in it.

When Asgard itself runs from a card (see [Install](Install)), that card is Asgard's own storage, and your games are in
`games-internal` on it.

## How to check free space

<a href="images/settings-storage.jpg"><img src="images/settings-storage.jpg" width="640" alt="Settings > Hardware > Storage"></a>

Settings > Hardware > **Storage**. The row on the Hardware page shows free space at a glance; the page shows:

| Row | What it shows |
|---|---|
| **Internal storage** | Free, total and used space of `/storage` |
| **SD card** | The same for a games card, and its file system, or "No SD card in" |
| **Games** | Whether `/storage/roms` is on the SD card or on the internal storage |
| **System** | The boot partition: the OS image and its updates |

The Storage page is new and not yet confirmed on a Thor. When Asgard runs from a card, **Internal storage** shows that
card's storage partition, since that's where `/storage` is.

## How to use the Files tool

<a href="images/files.jpg"><img src="images/files.jpg" width="560" alt="The Files tool: folders on the top screen, actions on the bottom"></a>

Asgard Files copies, moves, renames and deletes files on the Thor. Open it from Home's **Tools**: **Files**. The folder
is on the top screen; the places, what you're copying and the actions are on the bottom one. Touch works on both. Files
is new and not yet fully checked on a Thor.

| Button | Does |
|---|---|
| Up / Down | Move |
| A or Right | Open a folder |
| B or Left | Up one folder |
| X | Mark (to act on several items) |
| Y | Actions, on the bottom screen: pick with the d-pad and A, B closes them |
| LB / RB | Previous / next place |
| Select (−) | Show or hide hidden files |

**Places** are shortcuts to **SD card** (`/storage/games-external`), **ROMs** (`/storage/roms`) and **Thor**
(`/storage`). A place shows only if its folder exists.

**Actions** work on the marked items, or on the selected one if none are marked: **Copy**, **Move**, **Paste**,
**Rename**, **New folder**, **Delete**, **Mark all** and **Show hidden**.

### How to copy or move files

1. Select the file or folder, or mark several with X.
2. Y, then **Copy** or **Move**.
3. Open the folder where they should go, then Y, **Paste**.

The bottom screen shows the progress. **Stop** cancels it; what was already copied stays.

**Delete** asks first, and there's no trash: a deleted file is gone.

## How fast each storage is

| Storage | Speed | Notes |
|---|---|---|
| Internal (UFS 4.0) | 2.6–2.8 GB/s | Checked on a Thor |
| microSD (UHS-I) | about 76 MB/s | Works on a Thor. Android keeps the card's fast mode off as unstable, so this one is being watched for card errors after a sleep |

Big games (Switch, PS2, GameCube) load faster from internal storage. A U3/V30 card is fast enough to play from.

## Good to know

- Saves, settings and games survive updates. Only the read-only system is replaced.
- `installtointernal` copies settings and saves from the card, but not games: copy `roms` over yourself. See
  [Install](Install#4-optional-install-to-internal-storage).
- If the card's speed or errors after sleep worry you, the event log in `/storage/.config/thor/` records the system's warnings and errors, card errors among them.
  See [Troubleshooting and logs](Troubleshooting-and-Logs).
