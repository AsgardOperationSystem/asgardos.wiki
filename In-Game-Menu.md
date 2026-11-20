# In-Game Menu

While a game runs, the Home button opens Asgard's own menu on the bottom screen. It works the same way in every emulator, so you don't need to learn each emulator's hotkeys: save, load, take a screenshot, restart, quit, or go back to Home and leave the game waiting. It also has quick pages for performance, sound, Wi-Fi and Bluetooth. The AYN button opens a different menu, the [Thor Panel](Thor-Panel), which controls the device rather than the game.

## How to open and close it

- **Open:** tap the **Home** button on its own. Holding Home together with other buttons still works as the emulator's hotkey button.
- **Close and go back to the game:** press **B** at the top level, pick **Resume**, or press **+**.
- **Go back one level** inside a sub-menu: press **B**, or pick the **Back** tile.

The game pauses while the menu is open, if its emulator can pause. The menu's header says **Paused**, with the game's frame rate just before you opened it.

Move with the d-pad and press **A**, or tap a tile. The menu is a grid of big tiles, two to a row. The rarer and riskier actions (restart, quit) sit in sub-menus so the menu fits on the screen.

## What's in the menu

Every game gets **Resume**, **Sound**, **Wi-Fi and Bluetooth** and **Exit**. Games also get **Performance**. The rest depends on the emulator.

### Items for each emulator

| Emulator | Its own items |
|---|---|
| RetroArch (most retro consoles) | **RetroArch menu** (opens on the top screen), **Quick save** (current slot), **Quick load**, **Screenshot**. **Restart** is under Exit. |
| Azahar (3DS) | **Quick save**, **Quick load**, **Screen** (**Swap screens**, **Change layout**, **Custom textures** on/off), **Screenshot**. **Restart** is under Exit. |
| Eden (Switch) | **Docked mode** (docked is sharper, handheld is faster), **Speed limit** (unlock or restore the frame limit), **Performance overlay** (FPS and frame times), **Screenshot**. **Restart** is under Exit. No save states: Switch games save themselves. |
| Steam | **Steam overlay** (opens on the top screen), **Quick Access** (Steam's side menu). Exit has **Exit Steam**, which closes Steam and its game. Steam isn't paused. |
| Wind Waker HD | **Wind Waker HD settings** (opens on the top screen) |
| Everything else (melonDS, Dolphin, Eden Duo, DraStic, ports, PC apps...) | Only the common items |

Screenshots are saved by the emulator itself.

### Emulators that open their own menu instead

**PPSSPP** (PSP), **ARMSX2** and **AetherSX2** (PS2) and **Flycast** (Dreamcast) open their own menus when you tap Home, not Asgard's. They don't have the Performance, Sound or Wi-Fi and Bluetooth tiles yet.

## How to save and load

In RetroArch and Azahar games, pick **Quick save** or **Quick load**. The menu closes and the game continues after the action. RetroArch uses its current save slot; Azahar its quick slot.

Other emulators have no quick save in this menu. Use the game's own save, or the emulator's menu where it has one.

## How to restart or quit

Open **Exit**. It holds:

| Item | What it does |
|---|---|
| Back to Home | Leaves the game frozen in the background and returns to Home. See below. |
| Restart | Restarts the game. Unsaved progress is lost. Only for RetroArch, Azahar and Eden. |
| Quit and save log | For a game that hung: quits it and keeps its log and a crash dump, for [troubleshooting](Troubleshooting-and-Logs). |
| Quit game | Quits and goes back to Asgard Home. |

## How to go back to Home without quitting

Pick **Exit → Back to Home**. The game is frozen (stopped, not closed) and hidden. On Home's first tab a wide **Return to game** tile appears. Select it and press **A** to continue where you left off; sound and controls come back.

While the game waits, Home uses its own CPU, GPU, fan and screen settings, and the game's come back when you return. Starting a different game asks first, because the waiting game is closed and its unsaved progress is lost.

## The Performance tile

**Performance** has three pages for the running game:

| Page | What you set |
|---|---|
| CPU and GPU | The CPU clock cap for each core type (little, big, prime: **Off**, **Auto** or 25-100 %) and the GPU cap (**Auto** or 25-100 %) |
| Top screen | **Refresh rate**, **Brightness**, **OLED Ultra Black**, and **Colour** (**Warmth**, **Tint**, **Contrast**) |
| Bottom screen | **Refresh rate**, **Brightness**, and **Colour** |

- Use **left/right** to change a value. **A** steps it forward.
- An unset row says where its value comes from, for example `Emulator settings (80%)` or `OS (100%)`. Step past the last value to unset it again.
- Changes are saved to this game, so the next launch uses them too. They're the same values as the game's [Hardware Overrides](Hardware-Overrides).
- Changes apply when you leave the page or close the menu, not while you step.
- A core type you turn back on may need a game restart to be used.

> Status: checked on a Thor with the GPU cap in Eden (raised in game, applied without a restart, kept for the game). The CPU rows use the same path but weren't tried there. The screen pages haven't been confirmed on a Thor.

## The Sound tile

**Sound** shows the EQ and tone for the output that's playing (the speaker, or headphones in the jack):

- **Speaker EQ** or **Headphone EQ**
- **Bass** (below 100 Hz), **Mid** (around 1 kHz), **Treble** (above 8 kHz), each from -6 to +6 dB

Changes are heard at once, with no gap in the game's sound. They're the same settings as **Settings → Hardware → Audio**, so they stay after the game. Bluetooth has no EQ: the page then shows the speaker's and says so. If the game has its own EQ override, the page shows that one. See [Audio and EQ](Audio-and-EQ).

> New: built and tested off the device, not yet confirmed on a Thor.

## The Wi-Fi and Bluetooth tile

**Wi-Fi and Bluetooth** has two tiles, **Wi-Fi** and **Bluetooth**, each showing On or Off. They open the same pages as Settings, drawn as part of the menu: turn the radio on or off, join a network with the on-screen keyboard, pair, connect or disconnect headphones and controllers. **B** returns to the menu. See [Network and Remote Access](Network-and-Remote-Access) and [Bluetooth](Bluetooth).

> New: built and tested off the device, not yet confirmed on a Thor.

## Good to know

- Input in the first moment after the menu opens is ignored, so the Home tap itself doesn't pick anything.
- Some emulators can't pause: Steam and PC games keep running under the menu, and Dolphin can't pause either.
- Eden Duo's pause under the menu is new and not yet confirmed on a Thor.
- For things the menu doesn't have (an emulator's own options), use the emulator's menu where it has one, such as **RetroArch menu**.
- The AYN button's [Thor Panel](Thor-Panel) also has a **Quit game** tile and a screenshot of the top screen.
