# Cheats

Asgard OS lets you switch cheats on or off for each game from Home, for RetroArch and most standalone emulators. The cheat lists come from databases built into the image, so no internet connection is needed. Your choices are kept per game, and the emulator gets them the next time the game starts.

> Cheats are 🧪: built and tested off the device, not yet confirmed on a Thor.

## How to turn cheats on

1. In Home, select the game (don't start it).
2. Press **−** (Select) and pick **Cheats**. Or press **+** for **Game settings** and pick the **Cheats** row ("On at the next launch").
3. The page shows how many are on and where the list comes from, then one row per cheat. Press **A** (or tap) on a cheat to switch it on or off.
4. Start the game. The cheats that are on are applied at this launch.

To turn cheats off, open the same page and switch them off. The change applies at the next start.

## What's supported

| Console | Emulator | Where the cheats come from | Limits |
|---|---|---|---|
| Any console run by RetroArch | RetroArch | libretro's cheat database | |
| 3DS | Azahar | Sharkive | Read from the ROM's header |
| PSP | PPSSPP | Its CWCheat database | `.iso`, `.cso`, `.pbp`; not `.chd` yet |
| DS | melonDS, DraStic, SkyEmu | libretro's DS codes | |
| Game Boy / Color | SkyEmu | libretro's GameShark codes | None for SkyEmu's GBA |
| GB/GBC, GBA, NES, SNES, Mega Drive, Master System, Game Gear, PC Engine | Mednafen | libretro's, converted for Mednafen | A cheat whose code Mednafen can't run isn't listed |
| Dreamcast | Flycast | libretro's | |
| N64 | mupen64plus | Its own database, else libretro's | |
| PlayStation | DuckStation | libretro's | `.bin`/`.cue`, `.iso`, `.m3u`; not `.chd` |
| Switch | Eden, Eden Duo | switch-cheats-db | The game's title ID must be in the file name (`[0100…]`), or in an NSP's ticket. An XCI without it in the name isn't read. |
| GameCube / Wii | Dolphin | Dolphin's own game files | |
| PS2 | ARMSX2, AetherSX2 | pcsx2_cheats_collection | `.iso`, `.bin`, `.cso`; not `.chd` yet |

The list follows the emulator the game is set to. Change a game's emulator in **Game settings → Emulator** to get another emulator's cheats (see [Emulator and Game Settings](Emulator-and-Game-Settings)).

### Emulators without cheats here

For an emulator Asgard can't drive, the Cheats page says so and names one that has them. For example:

| Emulator | What the page tells you |
|---|---|
| NanoBoyAdvance (GBA) | No cheats: use RetroArch (mGBA) |
| gopher64, DaedalusX64 (N64) | Use mupen64plus (or RetroArch) |
| ares | Only raw cheats in its own menu: use RetroArch |
| DSperate (DS) | Has its own cheats, in its pause menu |
| Yaba Sanshiro (Saturn), BigPEmu (Jaguar) | Use RetroArch |
| RPCS3, Cemu, Vita3K, xemu and others | No cheat codes or no cheat engine |

Other messages you may see: "No cheats found for this game" (the database has nothing for it) and "No cheats for this game that *emulator* can run".

## Good to know

- **Applied at the next launch.** Switching a cheat while the game waits in the background does nothing until you quit and start it again.
- **Your own cheat files are safe.** If you made a cheat file inside the emulator itself, Asgard never overwrites or removes it. In Dolphin and DuckStation only the cheat lines change; your other game settings stay.
- **Choices are kept by cheat name**, per game, so they survive a database update and follow the game to another emulator with the same cheats.
- **Matching:** some emulators find a game's cheats by a code inside the file (3DS, PSP, Switch, GameCube/Wii, PS2, PlayStation, N64). Lists from libretro's database (RetroArch and others) are found by the game's name, so files named like the official release (for example `Golden Sun (USA).gba`) work best.
- **`.chd` files** aren't read for PSP, PS2 or PlayStation cheats yet.
- **RetroAchievements hardcore mode** doesn't allow cheats. See [RetroAchievements](RetroAchievements).
