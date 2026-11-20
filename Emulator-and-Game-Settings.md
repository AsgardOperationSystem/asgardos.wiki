# Emulator and game settings

Every game's settings come in three layers: the OS's defaults, then a console's (system's) settings, then the game's
own. A game uses its own value if it has one, otherwise its console's, otherwise the default. So you can set up a whole
console once and then change only the games that need something different. This page covers choosing the emulator and
core, the emulator's options (shaders, aspect ratio, Azahar's resolution and layout, and so on) and a game's own page.
The hardware rows (CPU, GPU, fan, screens, sleep) work the same way and have their own page:
[Hardware overrides](Hardware-Overrides).

Per-emulator and per-game settings are marked ✅ in the [feature list](https://github.com/AsgardOperationSystem/asgardos/blob/main/docs/features.md): they've been checked on a Thor.

## The three layers

| Layer | Where you set it | Applies to |
|---|---|---|
| Default | Nothing to set: the emulator's own default, or the OS's (full clocks, gyro off, the image's graphics driver, the Settings value for screens and sleep) | Every game |
| Console | Settings > Library > Consoles > *console* | Every game on that console without its own value |
| Game | Start (+) on a game, or Select (−) > Game settings | That game only |

A value you set at one layer never changes another layer. Clearing it makes the game or console follow the layer above
again.

## How to choose a console's emulator and core

<a href="images/settings-consoles.jpg"><img src="images/settings-consoles.jpg" width="640" alt="Settings > Library > Consoles"></a>

1. Open Settings > **Library** > **Consoles** (or General > **Emulator options**: it's the same list). Each console shows
   its current `emulator / core`.
2. Pick a console.
3. On **Emulator**, press left or right to choose another emulator. Choosing one also sets its first core.
4. If the emulator has more than one core (RetroArch does), choose one on **Core**.
5. **Use default** puts back the image's emulator and core for that console.

Which emulators each console has, and which one is the default: [Supported emulators](Supported-Emulators).

## How to change a console's emulator options

1. Settings > Library > Consoles > *console* > **Emulator options**.
2. The rows come from the emulator you chose for that console. For example:
   - RetroArch: **Aspect ratio**, **Shader set**, **Rewind**, **Auto save/load state**.
   - Azahar (3DS): **Resolution scale**, **Screen layout**, **Swap screens**, **Force 60 Hz (top screen)**, **Graphics
     backend**, shader options and more.
   - Eden (Switch): **GPU accuracy**, **ASTC texture decoding**, **Asynchronous GPU emulation**, **Flush GPU caches
     (stray pixels)**.
   - Every emulator: **GPU driver (Vulkan)**, **OpenGL driver**, and **Screen filter** where the emulator supports it.
3. Step a row with left and right. The first choice is always "not set", shown as what the row falls back to (see
   below).
4. **Hardware overrides** at the top opens the CPU, GPU, fan, gyro, sound, sleep and screen rows:
   [Hardware overrides](Hardware-Overrides).

Changes apply the next time a game starts.

## How to open a game's own settings

<a href="images/game-settings.jpg"><img src="images/game-settings.jpg" width="640" alt="A game's own settings: emulator, cheats, play time, Emulator options"></a>

<a href="images/game-emulator-options.jpg"><img src="images/game-emulator-options.jpg" width="640" alt="A game's Emulator options"></a>

- In a game list, press **Start (+)** on the game, or
- press **Select (−)** and choose **Game settings**.

The game's page has:

| Row | What it does |
|---|---|
| Emulator | "Same as *console*" until you pick one for this game only. Choosing one also sets its first core. |
| Core | The RetroArch core, when the emulator has more than one. |
| Use *console* settings | Appears once the game has its own emulator or core; clears them. |
| Cheats | The game's cheats, applied at its next launch. See [Cheats](Cheats). |
| Played | Your play time. |
| Emulator options | The same rows as the console's, for this game only. Unset rows follow the console. |
| Delete shader cache | Deletes the game's shader cache. It's rebuilt at the next launch. Try this when a game starts on a black screen. |

## How "not set" is shown

An unset row shows where its value comes from:

| The row says | Meaning |
|---|---|
| `Emulator settings (80%)` | The game has no value; it uses the console's, 80 %. (Only on a game's page.) |
| `OS (120 Hz)` | Neither the game nor the console sets it; it uses the OS's value, here the top screen's rate from Settings > Hardware > Display. |
| `Default` | Nothing in Asgard sets it; the emulator uses its own default. |

To clear a value, step the row until it shows one of these again.

**Known gap: a row can say `Default` when a value is in fact set for every game.** ROCKNIX can store a value for every
console at once, as `global.<option>` (and Asgard's image ships a few, such as `global.rewind=0` and
`global.autosave=1`). The game uses that value, but the settings row doesn't look it up, so it still says `Default`.
Only the label is wrong: what the game gets is right. This is listed as a known gap in the
[spec](https://github.com/AsgardOperationSystem/asgardos/blob/main/SPEC.md#16-known-gaps) (CFG-9).

## Where values are stored (advanced)

All of this is one file, `/storage/.config/system/configs/system.cfg`, one `key=value` per line. You can read it over
Samba or SSH. The nesting is in the key names:

| Layer | Key | Example |
|---|---|---|
| Game | `<system>["<file name>"].<option>` | `3ds["Pokemon X.3ds"].cpu_cap_mid=60` |
| Console | `<system>.<option>` | `3ds.cpu_cap_mid=80` |
| Every console (ROCKNIX) | `global.<option>` | `global.ratio=core` |
| Emulator and core | `<system>.emulator`, `<system>.core`, and the same with `["<file name>"]` | `gba["Game.gba"].emulator=...` |

When a game starts, its options are read in this order, and the first one with a value wins: the game's key, the
console's key, `system.<option>`, the bare `<option>`, then `global.<option>`. With nothing set, the emulator or the OS
decides. The emulator and core are read from the game's key, then the console's, then the image's default.

The `<system>` part is the console's short name, the same as its ROMs folder in most cases (`3ds`, `gba`, `switch`,
`psx`); [Supported emulators](Supported-Emulators) links to the full list. The file name is the game's file name with its
extension, not its path. Option names are the row names in lower case with `_` for spaces (`cpu_cap_mid`,
`top_refresh`, `ratio`, `shaderset`).

Worked example, from the spec. With these two lines:

```
3ds.cpu_cap_mid=80
3ds["Pokemon X.3ds"].cpu_cap_mid=60
```

Pokémon X runs its big cores at 60 %. Other 3DS games run at 80 %, and their row reads `Emulator settings (80%)`.
Games on other consoles run at full speed, and their row reads `OS (100%)`.

Prefer the Settings rows to editing the file. If you do edit it, do it while no game is running, and don't leave an empty
`key=` line: an empty value counts as unset.

## Good to know

- Options are stored per console, not per emulator. If you switch a console to another emulator, the values you set stay
  in place; only the rows shown change.
- An option row only appears if the chosen emulator has that option.
- Changes take effect at the next launch. The CPU, GPU and screen rows can also be changed while a game runs, from the
  in-game menu's **Performance** tile: [Hardware overrides](Hardware-Overrides).
- Settings' own Performance values (the `· menu` rows) apply only in Asgard Home. Games don't inherit them.
- An update keeps your settings. A new default the image adds later reaches your Thor once, and never over a value you
  set or cleared yourself.
- Cheats have their own page: [Cheats](Cheats).
