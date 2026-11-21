# Library and Games

Asgard Home builds your library from the game files on the Thor. Each console has its own folder, and every game file in it becomes a tile. Art and descriptions come from scraping, one game at a time. This page covers where to put games, how they're found, how to get art, and the tools and PC apps that sit beside your consoles.

## How to add games

<a href="images/home-games.jpg"><img src="images/home-games.jpg" width="560" alt="A console's games, with scraped box art"></a>

1. Copy each game into its console's folder under `/storage/roms/` (for example `/storage/roms/gba/` or `/storage/roms/switch/`). See [Storage and Files](Storage-and-Files) for ways to copy files: Samba over the network, a USB connection, or the Files tool on the Thor. Or use the [Library Manager](Library-Manager) from a browser, which finds the folder for you.
2. If the game doesn't show up, open **Settings → Library → Rescan library**.

With an SD card in, the games folder is on the card. **Settings → Hardware → Storage** shows where it is (the **Games** row).

### Folder names

Each console's folder name and the file types it takes are listed in [Supported emulators](https://github.com/AsgardOperationSystem/asgardos/blob/main/docs/supported-emulators.md) ("Games Path" and "Supported Extensions"). Some common ones:

| Console | Folder |
|---|---|
| Game Boy / Color / Advance | `gb`, `gbc`, `gba` |
| NES / SNES | `nes`, `snes` |
| Nintendo 64 | `n64` |
| Nintendo DS | `nds` |
| Nintendo 3DS | `3ds` |
| GameCube / Wii | `gamecube`, `wii` |
| Switch | `switch` |
| PlayStation / PS2 / PSP | `psx`, `ps2`, `psp` |
| Dreamcast | `dreamcast` |
| Ports (PortMaster) | `ports` |

See [Supported Emulators](Supported-Emulators) for which emulator runs each console.

### How games are found

- A file shows up if its extension is one its console takes. Files in the console folder and **one level of subfolders** are found (useful for multi-disc games or a folder per game).
- Tiles are sorted by name until you [reorder them](Home-Screen#how-to-reorder-tiles).
- Consoles with no games aren't shown.
- **Switch:** updates and DLC next to a game aren't shown as games (Eden loads them from there). Asgard recognises them by the title ID in square brackets in the file name, or `[dlc`.
- **3DS:** `.cia` files with "DLC" or "Update" in the name aren't shown as games (you install them into Azahar).

## How to get art and details

Select a game, press **−** (Select) and pick **Scrape this game**. The result appears under the menu, for example "Got the covers and screenshots from libretro". The tile and card update when it's done.

| Source | What you get | What you need |
|---|---|---|
| libretro thumbnails (the default) | Cover and screenshot, matched by the game's file name | Internet. No account. |
| ScreenScraper | Description, developer, release date, genre, cover, screenshot and logo, matched by checksum | Internet and a ScreenScraper developer ID (see below) |

> Scraping ⚠️: libretro thumbnails work. ScreenScraper is off unless you add your own developer ID, and is 🧪.

Good to know about scraping:

- libretro thumbnails cover the common consoles (NES, SNES, N64, Game Boy family, DS, 3DS, GameCube, Wii, PlayStation, PS2, PSP, Mega Drive, Master System, Game Gear, Dreamcast, Saturn, Sega CD, PC Engine, Atari 2600, Neo Geo Pocket, WonderSwan, Virtual Boy). There's no libretro source for Switch games.
- libretro matches by name, so a file named like the official release (for example `My Game (USA).gba`) finds art more often.
- **ScreenScraper** is used only when a developer ID and password are set. The image doesn't include one. You can ask ScreenScraper for your own on their forum and put it in [asgard.yml](Asgard-yml) under `screenscraper:` (`devid`, `devpassword`, and optionally your `username` and `password`, which raise your daily limit). **Settings → General → Profile** shows whether it's set. There's no Settings row to type it in.
- With no description scraped, the details view says "No description scraped for this game."
- **Settings → Library → Scrape missing** scrapes every game without a cover, one at a time, in the background. Its row
  shows how far it got; A again stops it. Scraping finishes before the Thor sleeps
  ([Sleep and screens off](Sleep-and-Screens-Off#downloads-and-scrapes-finish-first)).
- From a computer or phone, the [Library Manager](Library-Manager) uploads, renames, deletes and scrapes games.

### Using art you already have

Asgard reads art and details in ES-DE's layout, so files from ES-DE can be copied over:

- Art: `/storage/ES-DE/downloaded_media/<console>/covers/`, `screenshots/` and `marquees/`, each file named like the game file (for example `My Game (USA).png`).
- Details: `/storage/ES-DE/gamelists/<console>/gamelist.xml`. Asgard reads the name, description, developer, release date and genre.

Run **Rescan library** afterwards.

## The game actions menu

<a href="images/game-menu.jpg"><img src="images/game-menu.jpg" width="640" alt="The game actions menu"></a>

Press **−** on a game:

| Item | What it does |
|---|---|
| Scrape this game | Gets art (and details, with ScreenScraper) as described above. |
| Cheats | The game's cheats, on or off. See [Cheats](Cheats). |
| Game settings | The game's own page: emulator, core, cheats, play time, emulator options and hardware overrides, and **Delete shader cache**. See [Emulator and Game Settings](Emulator-and-Game-Settings) and [Hardware Overrides](Hardware-Overrides). |
| Details | Shows the description and play time on the card. |

**+** on a game also opens **Game settings** directly.

## Tools, ports and PC apps

<a href="images/files.jpg"><img src="images/files.jpg" width="560" alt="The Files tool in Tools"></a>

These appear as consoles beside your games.

| Console | What's in it | Status |
|---|---|---|
| Tools | Asgard Music (playlists, plays with the screens off) | ✅ |
| Tools | Files: copy, move, rename and delete on internal storage, ROMs and SD card | 🧪 |
| Tools | Firefox, with the Asgard keyboard on the bottom screen. Restores its tabs after you quit. | 🧪 |
| Tools | Terminal, with the Asgard keyboard (Ctrl, Alt, arrows, symbols) on the bottom screen | 🧪 |
| Tools | Moonlight, for streaming games from a PC | 🧪 |
| Ports | PortMaster, which installs and runs ports | |
| PC | Steam (ARM64 client, x86 games through FEX and Proton) and other `.desktop` apps | Steam ✅, other apps 🧪 |

Files, Firefox, Terminal and Moonlight open full screen on the right screens.

![Files](https://raw.githubusercontent.com/AsgardOperationSystem/asgardos/main/docs/screenshots/files.jpg)

### Steam

Steam runs x86 games through FEX and Proton, in a window on the top screen. Pad settings survive reboots, and covers and store details are fetched for you. Steam can't be paused. Its [in-game menu](In-Game-Menu) has the Steam overlay and Quick Access.

### PC apps

A `.desktop` file in the PC console runs its own command. If quitting doesn't stop the app, add `X-Asgard-Kill=<process name>` to the file to tell Asgard which process to stop.

## Good to know

- Play time is recorded for every game and app you start from Home, and shown in the details view and on the game's settings page.
- Starting a game while another waits in the background asks before closing the waiting one. See [Home Screen](Home-Screen#how-to-start-a-game).
- Changing which emulator runs a console or a single game: see [Emulator and Game Settings](Emulator-and-Game-Settings).
