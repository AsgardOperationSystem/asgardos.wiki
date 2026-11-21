# In-Game Menu

Tap **Home** during a game to open Asgard's menu on the bottom screen. It's the same in every emulator: save, load,
screenshot, restart, quit, or leave the game waiting while you go back to Home.

<a href="images/game-menu-paused.jpg"><img src="images/game-menu-paused.jpg" width="465" alt="The in-game menu over a Switch game in Eden"></a>

| Do this | Press |
|---|---|
| Open | **Home** on its own (Home + another button is still the emulator's hotkey) |
| Pick a tile | d-pad + **A**, or tap it |
| Back one level | **B**, or the **Back** tile |
| Close, back to the game | **B** at the top level, **Resume**, or **+** |

The game pauses while the menu is open, if its emulator can pause (Steam, PC games and Dolphin can't). The AYN button
opens a different menu, the [Thor Panel](Thor-Panel).

## What's in it

Every game gets **Resume**, **Performance**, **Sound**, **Wi-Fi and Bluetooth** and **Exit**. Some emulators add their
own tiles:

| Emulator | Extra tiles |
|---|---|
| RetroArch | **RetroArch menu**, **Quick save**, **Quick load**, **Screenshot** |
| Azahar (3DS) | **Quick save**, **Quick load**, **Screen** (swap, layout, custom textures), **Screenshot** |
| Eden (Switch) | **Docked mode**, **Speed limit**, **Performance overlay**, **Screenshot** |
| Steam | **Steam overlay**, **Quick Access**; Exit has **Exit Steam** |
| Wind Waker HD | **Wind Waker HD settings** |

**PPSSPP**, **ARMSX2**, **AetherSX2** and **Flycast** open their own menu on Home instead.

**Quick save** and **Quick load** (RetroArch, Azahar) use the emulator's current slot. Other emulators: save in the
game, or in the emulator's own menu.

## Exit: restart, quit, or leave it waiting

<a href="images/game-menu-exit.jpg"><img src="images/game-menu-exit.jpg" width="465" alt="Exit: Back to Home, Restart, Quit and save log, Quit game"></a>

| Tile | What it does |
|---|---|
| **Back to Home** | Freezes the game and hides it. A **Return to game** tile appears on Home's first tab. |
| **Restart** | Restarts the game; unsaved progress is lost (RetroArch, Azahar, Eden) |
| **Quit and save log** | For a hung game: quits and keeps its log and a crash dump ([Troubleshooting](Troubleshooting-and-Logs)) |
| **Quit game** | Quits to Home |

While a game waits in the background, Home runs with its own CPU, fan and screen settings. Starting another game asks
first, because the waiting one is closed.

## Performance

<a href="images/game-menu-performance.jpg"><img src="images/game-menu-performance.jpg" width="465" alt="Performance: CPU and GPU, top screen, bottom screen"></a>
<a href="images/game-menu-cpu.jpg"><img src="images/game-menu-cpu.jpg" width="465" alt="CPU and GPU caps for the running game"></a>

- **CPU and GPU:** a cap per core type (Off, Auto, 25-100 %) and for the GPU.
- **Top screen** 🧪 and **Bottom screen** 🧪: refresh rate, brightness, colour (and OLED Ultra Black on top).

Left/right changes a value. It's saved to this game, applies when you leave the page, and is the same value as the
game's [Hardware Overrides](Hardware-Overrides).

## Sound 🧪

<a href="images/game-menu-sound.jpg"><img src="images/game-menu-sound.jpg" width="465" alt="Sound: speaker EQ, bass, mid, treble"></a>

The EQ, bass, mid and treble of the output that's playing, heard at once. Same settings as
[Audio and EQ](Audio-and-EQ), so they stay after the game.

## Wi-Fi and Bluetooth 🧪

<a href="images/game-menu-network.jpg"><img src="images/game-menu-network.jpg" width="465" alt="Wi-Fi and Bluetooth tiles"></a>

The same pages as Settings: join a network, pair or connect headphones and controllers. See
[Network and Remote Access](Network-and-Remote-Access) and [Bluetooth](Bluetooth).

## Good to know

- The first moment after the menu opens ignores input, so the Home tap doesn't pick a tile.
- Eden Duo pauses under the menu 🧪.
- The [Thor Panel](Thor-Panel) also has **Quit game** and a top-screen screenshot.
