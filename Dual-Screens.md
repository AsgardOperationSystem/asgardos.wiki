# Dual Screens

The Thor has two OLED screens: a 1920×1080 top screen and a 1240×1080 touch screen below it. Asgard OS uses both: Home spreads across them, games go on the right screen, DS and 3DS games can use both, and each screen has its own refresh rate, brightness and colour settings. This page explains how the screens are used and how to set them up.

## How Home uses the screens

<a href="images/home-consoles.jpg"><img src="images/home-consoles.jpg" width="560" alt="Home on both screens"></a>

By default the tile grid, tabs and Settings are on the top screen, and the detail card and button hints are on the bottom screen. Press **L+R** in Home to swap them; the choice is saved. See [Home Screen](Home-Screen#how-to-swap-the-screens).

The [in-game menu](In-Game-Menu) and the [Thor Panel](Thor-Panel) always open on the bottom screen. The volume and brightness overlay shows on the top screen.

## How games use the screens

- A game's main window goes full screen on the **top screen**.
- If the game has nothing to show on the bottom screen, the bottom screen turns off shortly after launch.
- A game's second window (a DS touch screen, a companion app) goes to the **bottom screen**, which turns on for it. The game keeps the controls.

### Dual-screen emulators and ports

| What | How it uses the screens | Status |
|---|---|---|
| melonDS (DS, the default) | One window per screen: the DS top screen on top, the touch screen below | ✅ |
| RetroArch DS cores (melonDS, melonDS DS, DeSmuME) | One window spanning both screens: the DS top screen on the top panel, the touch screen on the bottom one | ✅ on first look; more testing to come |
| DraStic, SkyEmu (DS) | One window, on the top screen only | |
| Azahar (3DS) | Separate windows by default: the 3DS top screen on top, the bottom screen below. **Swap screens** and **Change layout** are in the [in-game menu](In-Game-Menu) under **Screen**; the layout can also be set per console or game in its emulator options. | ⚠️ (see [Supported Emulators](Supported-Emulators)) |
| Eden Duo (Switch) | Live companion windows on the bottom screen | ✅ |
| RetroArch games (other consoles) | Save-state and brightness controls on the bottom screen, if turned on (below) | |
| Wind Waker HD | Wii U GamePad window on the bottom screen | ✅ |
| Dusklight | Its second screen on the bottom screen | ✅ |
| Lumi-Dex | A Pokédex companion on the bottom screen while Brilliant Diamond runs in Eden | 🧪 |

✅ means checked on a Thor, ⚠️ partial, 🧪 built but not yet confirmed on a Thor.

### RetroArch controls on the bottom screen

For RetroArch games (other than DS), the bottom screen can show save-state and brightness controls while the game keeps focus on top. Set it in **Settings → Hardware → Display → Bottom screen → RetroArch games**: **Controls** (the default) or **Off**. Off leaves the bottom screen dark during RetroArch games. DS games spanning both screens don't get these controls.

## How to set brightness

<a href="images/settings-display.jpg"><img src="images/settings-display.jpg" width="640" alt="Settings > Hardware > Display"></a>

In **Settings → Hardware → Display**:

- **Separate screen brightness** off (the default): one **Brightness** row sets both screens, 10-100 %.
- **Separate screen brightness** on: each screen's page (**Top screen**, **Bottom screen**) has its own **Brightness** row.

The [Thor Panel](Thor-Panel)'s second page has the same thing as sliders, with a lock that links or separates the two screens. The top screen reaches its full brightness range.

## Refresh rate

<a href="images/settings-top-screen.jpg"><img src="images/settings-top-screen.jpg" width="640" alt="Settings > Hardware > Display > Top screen"></a>

<a href="images/settings-bottom-screen.jpg"><img src="images/settings-bottom-screen.jpg" width="640" alt="Settings > Hardware > Display > Bottom screen"></a>

Each screen has its own refresh rate, 60 or 120 Hz, in **Settings → Hardware → Display → Top screen / Bottom screen → Refresh rate**.

| Screen | Default | Notes |
|---|---|---|
| Top | 120 Hz | "120 Hz is smoother, 60 Hz saves battery." The [Thor Panel](Thor-Panel) has a quick toggle for it. |
| Bottom | 60 Hz | At 120 Hz its colours wash out (about 1.8× brighter, roughly half the saturation) until a fix is found. The row says **120 Hz (washed out)**. |

Switch games run the top screen at 60 Hz by default: no Switch game goes faster, and it saves power. A console's or game's own refresh-rate override can change that (see below). This default is new and not yet confirmed on a Thor.

## How to match the screens' colours

The two panels look different out of the box (the bottom is warmer). Each screen has its own white balance in **Settings → Hardware → Display → Top screen / Bottom screen**:

| Row | Range |
|---|---|
| Warmth | 10 cooler … Neutral … 10 warmer |
| Tint | 10 greener … Neutral … 10 pinker |
| Contrast | 10 softer … Neutral … 10 punchier |

The bottom screen defaults to **Tint 3 pinker** and **Contrast 3 punchier**, chosen by eye to sit close to the top screen while keeping detail in the shadows. It isn't an exact match. Changes show at once and cost no performance.

## OLED Ultra Black

**Settings → Hardware → Display → Top screen → OLED Ultra Black** (top screen only, on by default) gives deeper blacks. Off shows more detail in dark areas and is a bit brighter. Changing it turns the top screen off and on for a moment to apply it.

## Per-console and per-game screen settings

A console or a single game can have its own refresh rate, brightness, warmth, tint and contrast for each screen, plus Ultra Black on the top. Set them in the game's or console's **Emulator options → Hardware overrides → Top screen / Bottom screen**, or while playing from the [in-game menu](In-Game-Menu#the-performance-tile)'s **Performance** tile. They last only while that game runs and never change your Settings values. See [Hardware Overrides](Hardware-Overrides).

## Burn-in protection and screens off

Both screens are OLED, so static images can burn in. Asgard turns them off when they aren't needed:

- **X in Home** turns both screens off. Any button turns them back on, and that press does nothing else.
- **Screens off after** (**Settings → Hardware → Display**) turns both screens off after a time without input: **2 min**, **5 min** (the default), **10 min** or **Never**. Any input turns them back on.
- The power button wakes screens that are off instead of putting the Thor to sleep.

See [Sleep and Screens Off](Sleep-and-Screens-Off) for sleep, and for games that keep running with the screens off.

## Touch

Both screens are touchscreens, calibrated for how the panels are mounted. If a tap lands in the wrong place, recalibrate in **Settings → Hardware → Calibration** (see [Calibration](Calibration)).

## Good to know

- **Known issues:** the top screen sometimes hangs at a game launch (intermittent, rarer than before), and the bottom screen can flicker. Neither is fixed yet.
- The Screen filter (**Settings → Hardware → Display → Screen filter**) sets how games are scaled to the screens: bilinear (the default), nearest neighbour, sharp bilinear or FSR where the emulator has them. A console's or game's own setting wins.
- The screen settings are kept across restarts and updates.
