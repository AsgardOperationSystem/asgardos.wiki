# Battery life

The Thor's battery goes to four things: the two OLED screens, the CPU, the GPU, and whatever stays on in the
background (radios, fan, stick lights, sensors). Asgard gives you a setting for each one, and lets you limit only the
games that need it, so a 2D game can run cool and slow while a Switch game keeps full speed. This page lists every
lever, how to read the battery report, how the charge limit works, and what to expect from sleep.

Marks used here: **new** means built and tested on a computer, but not yet confirmed on a real Thor.

## What uses the battery

| Part | What raises it | Lever |
|---|---|---|
| Screens | Brightness, 120 Hz, both screens on | Brightness, refresh rate, X (screens off), idle timeout |
| CPU | Higher clocks, more cores online | CPU cap per core type, per system or game |
| GPU | Higher clocks, demanding 3D games | GPU cap, per system or game |
| Radios | Wi-Fi and Bluetooth on | Turn them off, or off while the screens are off |
| Fan | Sport mode or a high fixed speed | Fan mode |
| Extras | Gyro (keeps a sensor processor awake), stick lights | Leave them off unless a game needs them |

## How to cap the CPU and GPU

<a href="images/settings-performance.jpg"><img src="images/settings-performance.jpg" width="640" alt="Settings > Hardware > Performance: the menu's CPU and GPU caps and the fan"></a>

The Thor has three kinds of CPU core. You can cap each kind at 25–100 % of its top clock, or switch it off.

| Core type | Settings label | Cores |
|---|---|---|
| Little | Little core (A510) | 3× Cortex-A510. The first one always stays on. |
| Big | Big cores (A715/A710) | 2× A715 + 2× A710 |
| Prime | Prime core (X3) | 1× Cortex-X3 |

**In Asgard Home (the menus):** go to **Settings > Hardware > Performance**. The rows marked "· menu" apply only
while you're in Asgard Home. Defaults: little 90 %, big 75 %, prime 75 %, GPU 100 %.

**In games:** games start at stock: every core on, full clocks. To limit a game or a whole system, set a cap in its
**Hardware overrides** (see [Hardware overrides](Hardware-Overrides)). Per game and per system you can also pick
**Auto**, which lowers the maximum clocks on its own to what the game needs.

**While playing:** press Home to open the [in-game menu](In-Game-Menu), then **Performance > CPU and GPU**. A change
is saved to that game and applies when you leave the page. This was checked on a Thor with the GPU cap; the CPU rows
use the same path but weren't tried there. PPSSPP, ARMSX2, AetherSX2 and Flycast open their own menus, so they don't
have this tile yet: set their caps in Settings instead.

Good to know:
- At least one core type always stays on; Settings won't let you switch them all off.
- If you turn a core type back on mid-game, the game may need a restart to use it.

## How to lower the screens' power

- **Refresh rate.** **Settings > Hardware > Display > Top screen > Refresh rate**: 120 Hz is smoother, 60 Hz saves
  battery. The bottom screen already defaults to 60 Hz. The [Thor Panel](Thor-Panel) also has a 120 Hz toggle for the
  top screen.
- **Switch games default to 60 Hz on the top screen.** No Switch game runs faster than 60 fps, so 120 Hz would only
  cost power. Home itself stays at 120 Hz. You can change it back per system or per game in Hardware overrides.
  **New:** the saving hasn't been measured yet.
- **Brightness.** **Settings > Hardware > Display > Brightness**, or the volume/brightness page of the
  [Thor Panel](Thor-Panel). **Separate screen brightness** lets you dim the bottom screen on its own. Per game, each
  screen's brightness can also be set in Hardware overrides.
- **Turn the screens off.** In Asgard Home, press **X** to turn both screens off (handy while music plays or a download
  runs). Any button wakes them and does nothing else.
- **Idle timeout.** **Settings > Hardware > Display > Screens off after**: 2, 5 (default) or 10 minutes, or Never.
  This is also OLED burn-in protection.

## How to save power with the radios

- Turn off Wi-Fi or Bluetooth when you don't need them: **Settings > Hardware > Network**, or **Airplane mode** in the
  [Thor Panel](Thor-Panel).
- For games that keep running with the screens off (music, for example), **Settings > Hardware > Performance** has
  **Wi-Fi while screens off** and **Bluetooth while screens off**. Both are On by default. Set to Off, the radio goes
  off when the screens go off and comes back with them; Bluetooth devices that were connected reconnect on their own.
  See [Sleep and screens off](Sleep-and-Screens-Off).

## How to set the fan

**Settings > Hardware > Performance > Fan**, or the fan card in the [Thor Panel](Thor-Panel).

| Mode | What it does |
|---|---|
| Quiet, Smart (default), Sport | A curve that follows temperature, from quietest to coolest |
| 30 %, 50 %, 75 %, 100 % | A fixed speed. It stays set across game launches. |

A faster fan uses more power and makes noise; a slower one lets the Thor run warmer. The fan's power is cut during
sleep whatever mode you pick. Per game, set the fan in Hardware overrides.

## How to limit only what you need

Most battery settings can be set per system and per game, and the game's value wins over the system's, which wins over
Settings. So you can, for example, cap every Game Boy game at low clocks and leave Switch games alone. The overrides
last only while the game runs; Home gets its own profile back when you leave. Everything about this is on
[Hardware overrides](Hardware-Overrides).

## Quick recipes

These are starting points, not measured results. Try them, then check the battery report.

| Situation | Try this |
|---|---|
| Long flight, mixed games | Top screen 60 Hz, brightness lower, Wi-Fi and Bluetooth off (Airplane mode), fan Quiet, charge to 100 % before you leave (charge limit **100%**) |
| 2D retro (NES, SNES, Game Boy, GBA) | Per system: big cores and prime core Off or 25–50 %, GPU 25–50 %, top screen 60 Hz, fan Quiet |
| PS1, N64, DS | Per system: big cores 50–75 %, prime core Off or low, GPU 50 %, or Auto for both |
| Switch (Eden) | Keep the CPU at stock or Auto; top screen stays at its 60 Hz default; lower brightness; fan Smart |
| Music with the screens off | Set the player's sleep mode to "Screens off, keep running"; Wi-Fi while screens off: Off |
| Menus and browsing your library | The Home profile already caps the CPU; drop the top screen to 60 Hz if you stay long |

If a game stutters after a change, raise the cap one step at a time.

## How to see what used the battery

<a href="images/settings-battery.jpg"><img src="images/settings-battery.jpg" width="640" alt="Settings > Hardware > Battery"></a>

**Settings > Hardware > Battery** ("What used it since it was unplugged") shows:

- **Now:** the level, the current draw, and about how long it will last at this rate.
- **Charging since …** while it's charging.
- **Since unplugged …:** the level then and now.
- One row per activity since the last unplug (Sleep, Home, each game with its emulator), with its time, % used and
  average current.

The battery gauge updates in coarse, delayed steps, so a short activity's figures don't mean much. Trust rows that
cover several minutes or more.

## How the charge limit works

<a href="images/settings-performance-sleep.jpg"><img src="images/settings-performance-sleep.jpg" width="640" alt="Settings > Hardware > Performance: charge limit, bypass charging, sleep mode"></a>

**Settings > Hardware > Performance > Charge limit:**

| Choice | What happens |
|---|---|
| 80% (default) | Charging stops at 80 % and starts again at 75 %. At the limit the charger runs the Thor and the battery rests. |
| 100% | Charges to 100 %, then stops and starts again at 95 %. |
| Off | No limit: the charger's own behaviour. |

While the battery sits at the limit, it can read "Not charging". That's normal.

If the Thor sleeps on the charger below the limit, it wakes briefly to stop charging near the limit, then sleeps
again. It may go a little past the limit.

**Bypass charging** (same page): on the cable, the Thor runs from the charger and leaves the battery alone. It only
charges if the battery drops below 20 %. Use it for long sessions plugged in.

### Gauge recalibration (new)

Kept under a limit, the battery gauge drifts: each day it counts a little more charge as "full", so the shown level
reads low. When it has drifted 5 % since the last full charge, the next charge goes to 100 % once, and the Charge limit
row says "The next charge goes to 100% once, to recalibrate the battery gauge". After that the limit applies again.
This doesn't happen with bypass charging or with the limit off. **New:** not yet confirmed on a Thor.

## What to expect from sleep

Closing the lid puts the Thor in a deep sleep. Measured on one Thor, sleep draws about 20–30 mA, roughly 0.3 % of the
battery an hour, so a night's sleep costs a few percent. Lower than about 22 mA isn't possible yet; that's being
worked on.

Right after a full charge, the gauge can make a sleep look almost free. That's a measuring artifact: judge sleep drain
from a sleep of an hour or more, started well below full. More on sleep in [Sleep and screens off](Sleep-and-Screens-Off).

## Good to know

- Games start at full clocks unless a system or game override says otherwise. The Home profile in Settings doesn't
  apply to games.
- The gyro keeps a sensor processor awake. Settings says "Uses more battery" for that reason; turn it on only for games
  that use it ([Gyro](Gyro)).
- A game set to "Screens off, keep running" stays awake with the screens off: the big and prime cores go offline and
  the little cores are capped, but it still uses much more than real sleep.
- Battery figures on this page come from one unit. Yours may differ.
