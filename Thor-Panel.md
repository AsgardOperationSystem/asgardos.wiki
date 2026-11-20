# Thor Panel

The Thor Panel is the device's quick menu, opened with the **AYN button** at any time, in Home or in the middle of a game. It shows how the Thor is doing (frame rate, temperature, clocks, power, memory) and lets you change common settings without leaving the game. Its layout follows AYN's Android panel. The Home button's [in-game menu](In-Game-Menu) controls the game; this panel controls the device.

> The Thor Panel is 🧪: it was rebuilt in Asgard Home's style, and touch and the live toggles haven't been checked on a Thor yet.

## How to open and close it

- Press the **AYN button** to open it on the bottom screen.
- Press the **AYN button** again to close it. **B** and **+** do nothing here; only the AYN button (or the **Quit game** tile) closes it.

While the panel is open, the running game is **frozen**, and it continues when the panel closes. The game doesn't see your button presses meanwhile.

## Moving around

- **LB / RB** switch between the two pages, **Controls** and **Sound & light**. You can also tap the page names at the top.
- **D-pad** moves the selection, **A** uses it.
- Everything can be tapped.

The top bar shows the time, the network traffic (KB/s) and the battery level, with ⚡ while charging.

## Page 1: Controls

<a href="images/thor-panel-controls.jpg"><img src="images/thor-panel-controls.jpg" width="465" alt="Thor Panel, Controls page"></a>

### Status

| Card | What it shows |
|---|---|
| Current FPS | The game's frame rate, and "Top screen at 60/120 Hz" |
| Temp | The hottest temperature sensor, in °C |
| Fan | The fan mode, whether it's a curve or a fixed speed, and the fan's current speed (%) |
| Gauges | **CPU** (GHz), **GPU** (MHz), **PWR** (watts drawn from the battery), **RAM** (GB used) |

The values refresh every two seconds.

### Quick toggles

Eight tiles, in AYN's order. A lit tile is on.

| Tile | What it does |
|---|---|
| Wi-Fi | Turns Wi-Fi on or off. Turning it on also ends Airplane mode. |
| Airplane mode | Turns every radio off. Turning it off brings Wi-Fi and Bluetooth back as they were. |
| Vibration | Turns RetroArch's rumble on or off. Other emulators aren't affected. |
| Ambient LED | Turns the stick lights on or off. Colours are set in **Settings → Hardware → Display → Stick lights**. |
| Screenshot | Saves a picture of the top screen to `/storage/roms/screenshots/`, named after the running game. |
| Clean memory | Frees cached memory and shows how much was freed. |
| Quit game | Quits the running game and closes the panel. Says "No game running" otherwise. |
| 120 Hz / 60 Hz | Switches the top screen between 120 and 60 Hz. The tile shows the current rate. |

A short message confirms what a tile did, for example "Wi-Fi off" or "Freed 412 MB".

### Fan modes

Select the **Fan** card and press **right** or **A** for the next mode, **left** for the previous one. Tapping it steps to the next mode.

| Mode | What it is |
|---|---|
| Quiet | Fan curve, quietest |
| Smart | Fan curve, moderate (the default) |
| Sport | Fan curve, aggressive |
| 30% / 50% / 75% / 100% | A fixed speed |

There's no "off": the Thor needs some airflow under load. A fixed speed is kept across game launches. The same setting is in **Settings → Hardware → Performance → Fan**, and a game can have its own (see [Hardware Overrides](Hardware-Overrides)).

## Page 2: Sound & light

<a href="images/thor-panel-sound-light.jpg"><img src="images/thor-panel-sound-light.jpg" width="465" alt="Thor Panel, Sound & light page"></a>

| Row | What it does |
|---|---|
| Volume | The system volume |
| Top screen | The top screen's brightness |
| Bottom screen | The bottom screen's brightness |
| Lock (Linked / Separate) | **Linked:** both screens move together. **Separate:** each screen has its own brightness. |

- Select a slider and press **left/right** to change it in steps of 5 %, or tap or drag anywhere on the row.
- With the lock on **Linked**, moving either brightness slider moves both. Switching to Linked puts both screens at the top screen's level.
- Brightness doesn't go below 5 %, so a screen can't go fully black and be lost.

These are the same settings as **Settings → Hardware → Audio → Volume** and **Settings → Hardware → Display** (**Separate screen brightness**). See [Dual Screens](Dual-Screens).

## The volume and brightness overlay

When you change the volume or brightness with the Thor's buttons, a small slider appears at the top of the top screen for about a second and a half, above any game. It shows what changed (volume or brightness) and the new level. This overlay is ✅ checked on a Thor.

## Good to know

- The panel freezes the game, so you can open it mid-action.
- The **Vibration** tile only changes RetroArch's rumble setting.
- The **Screenshot** tile captures the top screen only. The in-game menu's **Screenshot** (RetroArch, Azahar, Eden) is saved by the emulator instead.
- The **120 Hz** tile changes the top screen's setting for everything. A game or console with its own refresh-rate override (Switch games default to 60 Hz) uses its own. See [Dual Screens](Dual-Screens#refresh-rate).
