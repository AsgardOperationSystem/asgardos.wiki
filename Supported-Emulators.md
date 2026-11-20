# Supported emulators

Asgard ships every system ROCKNIX supports, about 140 of them, with standalone emulators and RetroArch cores. This page
summarises the ones in common use on the Thor: which emulator runs a system by default, what else you can pick, how
well it's been checked, and what to watch out for. For every system's ROM folder, file extensions and cores, see the full
list:
[docs/supported-emulators.md](https://github.com/AsgardOperationSystem/asgardos/blob/main/docs/supported-emulators.md).

Status marks: ✅ checked on a real Thor · 🧪 built, not yet checked on a Thor · ⚠️ works with a limit or workaround.
**Menu** is what the Home button's in-game menu offers in that emulator: **Full** (quick save/load and the emulator's own
items), **Resume / Quit**, or **Its own** (the emulator opens its own menu instead). See [In-game menu](In-Game-Menu).

## Consoles

| System | Default | Also available | Status | Menu | Good to know |
|---|---|---|---|---|---|
| Game Boy / Color | RetroArch (Gambatte) | mednafen, SameBoy, mGBA, SkyEmu, ares and more | ✅ | Full | |
| Game Boy Advance | RetroArch (mGBA) | NanoBoyAdvance, mednafen, gpSP, SkyEmu and more | ✅ | Full | NanoBoyAdvance has no cheats; use RetroArch's mGBA for those. |
| NES / SNES | RetroArch (Nestopia / Snes9x) | Mesen, FCEUmm, bsnes, mednafen, ares and more | ✅ | Full | |
| Nintendo 64 | RetroArch (Mupen64Plus-Next) | gopher64, mupen64plus, ares | ✅ | Full | |
| Nintendo DS | melonDS | DraStic, DSperate, RetroArch cores | ✅ | Resume / Quit | melonDS uses both screens, one window each. RetroArch's DS cores span both screens (checked, more testing to come). DraStic and SkyEmu show one window, on the top screen. |
| Nintendo 3DS | Azahar | | ⚠️ | Full | Screens, layout, HD textures, Force 60 Hz and gyro. Alpha Sapphire freezes the Thor at auto resolution: use 2×. |
| GameCube / Wii | Dolphin | RetroArch (Dolphin) | ✅ | Resume / Quit | Dolphin can't be paused from the menu. |
| Switch | Eden | Eden Duo | ✅ | Full | Docked mode, speed limit, overlay. `.nsz` files aren't supported. Eden Duo shows live companion windows on the bottom screen. Switch games default to 60 Hz on the top screen 🧪. |
| PlayStation 2 | ARMSX2 | AetherSX2 | ✅ | Its own | |
| PSP | PPSSPP | RetroArch (PPSSPP) | 🧪 | Its own | |
| Dreamcast | Flycast | RetroArch (Flycast) | 🧪 | Its own | |

Other systems in the image with a standalone emulator as default, not individually checked on Asgard: PlayStation 3
(RPCS3), PS Vita (Vita3K), Wii U (Cemu), Saturn (Yaba Sanshiro), Xbox (xemu), Sega Model 3 (Supermodel), Naomi and
Atomiswave (Flycast), Laserdisc (Hypseus Singe), DOOM (GZDoom), ScummVM, OpenBOR and iOS (touchHLE). PlayStation 1 and
most older systems run on RetroArch by default.

## PC, ports and apps

| What | Runs with | Status | Menu | Good to know |
|---|---|---|---|---|
| Steam | Steam's ARM64 client | ✅ | Full | x86 games through FEX and Proton, in a window on the top screen. Can't be paused. Checked with Baba Is You, Hollow Knight and Undertale. |
| PC (`.desktop` apps) | Their own command | 🧪 | Resume / Quit | Steam plus native apps. |
| Wind Waker HD | ZeldaWWHDRecomp | ✅ | Its own | Wii U GamePad window on the bottom screen. |
| Dusklight | Twilight Princess port | ✅ | Resume / Quit | Companion on the bottom screen. |
| Gen1 Recomp | LÖVE | ⚠️ | Resume / Quit | Pokémon Red/Blue/Yellow. Runs under XWayland, because it gets no input otherwise. |
| Lumi-Dex | | 🧪 | | Pokédex companion on the bottom screen while Brilliant Diamond runs in Eden. |

Wind Waker HD, Dusklight, Gen1 Recomp and Lumi-Dex aren't in the image: you install them yourself in `/storage`, and
Asgard places their windows on the right screens. Other ports run through PortMaster, the Ports system's launcher.

## Tools

| Tool | Status | Good to know |
|---|---|---|
| Asgard Music | ✅ | Playlists, plays with the screens off. |
| Files (Asgard Files) | 🧪 | Copy, move, rename and delete across internal storage, ROMs and the SD card. See [Storage and files](Storage-and-Files). |
| Firefox | 🧪 | Restores its tabs after Quit. Keyboard on the bottom screen. |
| Terminal | 🧪 | Keyboard with Ctrl, Alt, arrows and symbols on the bottom screen. |
| Moonlight | 🧪 | Game streaming from a PC. |

## How to change the emulator

Every console can use any emulator or core it lists, set for the whole console or for one game. See
[Emulator and game settings](Emulator-and-Game-Settings). Emulator versions are listed in Settings > **About** >
**Emulators** 🧪.

## Good to know

- Every ROCKNIX system is in the image, but only the ones in the tables above have been used and checked on Asgard.
- Put games in the system's folder under `/storage/roms/` (the folder names are in the
  [full list](https://github.com/AsgardOperationSystem/asgardos/blob/main/docs/supported-emulators.md)). Only systems
  with games show in Asgard Home. See [Library and games](Library-and-Games).
- The arcade systems CPS-I, CPS-II and CPS-III list AdvanceMame as a choice, but it isn't in the image: picking it won't
  start the game. Stay with the default (FinalBurn Neo) or a MAME core.
- Every emulator gets the same hardware overrides (CPU, GPU, fan, screens, sleep, gyro): see
  [Hardware overrides](Hardware-Overrides).
- Which emulators have cheats: [Cheats](Cheats). Which use the gyro: [Gyro](Gyro).
- More detail on each emulator's limits is in the
  [Emulators, ports and tools](https://github.com/AsgardOperationSystem/asgardos/blob/main/docs/emulators.md)
  table.
