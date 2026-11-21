# Battery life

The battery goes to the screens, the CPU, the GPU, and whatever stays on (radios, fan, lights, gyro). Asgard has a
setting for each, and lets you limit only the games that need it.

| Part | Lever | Where |
|---|---|---|
| Screens | Brightness, 60 Hz, screens off | Settings > Hardware > **Display** |
| CPU, GPU | Caps per core type, per game | Settings > Hardware > **Performance**, Hardware overrides |
| Radios | Off, or off with the screens | Settings > Hardware > **Network**, Thor Panel |
| Fan | Quiet / Smart / Sport, fixed speeds | Settings > Hardware > **Performance** |
| Extras | Gyro, stick lights: leave off | |

## CPU and GPU

<a href="images/settings-performance.jpg"><img src="images/settings-performance.jpg" width="640" alt="Settings > Hardware > Performance: the menu's CPU and GPU caps and the fan"></a>

Three core types (little A510, big A715/A710, prime X3), each capped at 25–100 % or Off, plus the GPU.

- **In Home:** the "· menu" rows in **Settings > Hardware > Performance**.
- **In games:** stock clocks unless you set a cap, or **Auto**, in the system's or game's
  [Hardware overrides](Hardware-Overrides).
- **While playing:** Home > **Performance > CPU and GPU** ([in-game menu](In-Game-Menu)). Saved to that game.

<a href="images/game-menu-cpu.jpg"><img src="images/game-menu-cpu.jpg" width="465" alt="The in-game menu's CPU and GPU caps"></a>

A game's setting beats its system's, which beats Settings. If a game stutters, raise its cap one step.

## Screens

<a href="images/settings-display.jpg"><img src="images/settings-display.jpg" width="640" alt="Settings > Hardware > Display"></a>

- **Top screen > Refresh rate:** 60 Hz saves power. Switch games default to 60 Hz; the bottom screen too.
- **Brightness**, and **Separate screen brightness** to dim the bottom one.
- **X** in Home turns both screens off; **Screens off after** does it when idle.

## Fan

**Quiet**, **Smart** (default), **Sport** follow the temperature; **30–100 %** is a fixed speed. Off during sleep.

## Quick recipes

| Situation | Try this |
|---|---|
| Long flight | Top 60 Hz, lower brightness, Airplane mode, fan Quiet, charge limit 100 % before you go |
| 2D retro | Per system: big and prime Off or 25–50 %, GPU 25–50 %, fan Quiet |
| PS1, N64, DS | Per system: big 50–75 %, prime low, GPU 50 %, or Auto |
| Switch | CPU stock or Auto, lower brightness, fan Smart |
| Music, screens off | Sleep mode "Screens off, keep running", Wi-Fi while screens off: Off |

## What used the battery

<a href="images/settings-battery.jpg"><img src="images/settings-battery.jpg" width="640" alt="Settings > Hardware > Battery"></a>

**Settings > Hardware > Battery:** the level and draw now, and one row per activity since unplugging (Home, Sleep,
each game) with time, % used and average current. Trust rows of several minutes or more: the gauge is coarse.

## Charge limit

<a href="images/settings-performance-sleep.jpg"><img src="images/settings-performance-sleep.jpg" width="640" alt="Settings > Hardware > Performance: charge limit, bypass charging"></a>

| Charge limit | |
|---|---|
| **80 %** (default) | Stops at 80, starts again at 75. "Not charging" at the limit is normal. |
| **100 %** | Stops at 100, starts again at 95 |
| **Off** | The charger's own behaviour |

**Bypass charging:** on the cable, run from the charger and leave the battery alone (charges only below 20 %).

**Gauge recalibration** 🧪: when the gauge has drifted 5 %, the next charge goes to 100 % once, and the row says so.

## Sleep

A night's sleep costs a few percent. Judge it from a sleep of an hour or more, started well below full.
See [Sleep and screens off](Sleep-and-Screens-Off).
