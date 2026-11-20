# Hardware overrides

Hardware overrides let one console, or one game, run the Thor differently from the rest: a lower CPU clock to save
battery, a fixed fan speed, 60 Hz on the top screen, the gyro on, Bluetooth off while the screens are off. Every
emulator gets the same set. An override lasts only while the game runs: when it ends, the Thor goes back to your
Settings values, and those values are never changed by an override.

## What you can override

<a href="images/hardware-overrides.jpg"><img src="images/hardware-overrides.jpg" width="640" alt="Hardware overrides: CPU cores, GPU, fan, gyro, Sound EQ, Sleep"></a>

<a href="images/hardware-overrides-screens.jpg"><img src="images/hardware-overrides-screens.jpg" width="640" alt="Further down: Sleep and the two screens"></a>

<a href="images/hardware-overrides-bottom-screen.jpg"><img src="images/hardware-overrides-bottom-screen.jpg" width="640" alt="One screen's overrides: refresh rate, brightness and colour"></a>

Open **Emulator options** > **Hardware overrides** on a console's page (Settings > Library > Consoles > *console*) or on
a game's page (Start (+) on the game, or Select (−) > Game settings). The rows:

| Row | Choices | When not set |
|---|---|---|
| Little core (A510) | Off, Auto, 25–100 % | 100 % (full clock) |
| Big cores (A715/A710) | Off, Auto, 25–100 % | 100 % |
| Prime core (X3) | Off, Auto, 25–100 % | 100 % |
| GPU (Adreno 740) | Auto, 25–100 % | 100 % |
| Fan | Quiet, Smart, Sport, 30 %, 50 %, 75 %, 100 % | Settings > Hardware > Performance > Fan |
| Gyro (motion sensors) | On, Off | Off |
| Sound EQ > Speaker EQ | Thor's own, Joey's, Off | Settings > Hardware > Audio |
| Sound EQ > Headphone EQ | Thor's own, AutoEQ profile, Off | Settings > Hardware > Audio |
| Sleep > Lid / power button | Suspend, Screens off, keep running | Settings > Hardware > Performance > Sleep mode |
| Sleep > Wi-Fi while screens off | On, Off | Settings > Hardware > Performance |
| Sleep > Bluetooth while screens off | On, Off | Settings > Hardware > Performance |
| Top screen > Refresh rate, Brightness, Warmth, Tint, Contrast, OLED Ultra Black | As in Settings > Hardware > Display | Settings > Hardware > Display |
| Bottom screen > Refresh rate, Brightness, Warmth, Tint, Contrast | As in Settings > Hardware > Display | Settings > Hardware > Display |

The CPU percentages are a cap on each core type's top clock. **Off** takes that core type's cores offline; at least one
type always stays on, so the menus won't let you turn all three off. **Auto** lowers the clock ceiling as far as it can
while the game keeps its frame rate. The feature list doesn't list Auto separately, so treat it as new.

## Which value wins

For each row, the first of these that is set wins:

1. The game's own override.
2. The console's override.
3. The global value: for most rows that's your Settings value; for the CPU and GPU caps it's full speed; for the gyro
   it's off.

An unset row says which one it's following: `Emulator settings (60 Hz)` means the console's override, `OS (120 Hz)`
means the global value. See [Emulator and game settings](Emulator-and-Game-Settings) for how that works.

Two exceptions to "the global value":

- **CPU and GPU caps don't follow Settings.** The `· menu` rows in Settings > Hardware > Performance apply only in Asgard
  Home. Every game starts at full clocks with every core on, and only its overrides lower that.
- **The gyro doesn't follow Settings either.** Settings > Hardware > Performance > Gyro is for the menu only. A game
  gets the gyro only if it, or its console, has Gyro set to On. See [Gyro](Gyro).

## How overrides apply

- They apply when the game starts.
- Back to Home puts your menu's CPU, GPU, fan and screen settings back while the game waits, and returning to the game
  puts its overrides back before it continues.
- When the game ends, everything returns to your Settings values.
- An override never writes over a Settings value. If you change the top screen's refresh rate in Settings later, every
  game without its own override follows the new value.

## Example: run all Switch games at 60 Hz on the top screen

You don't need to do anything: the image already sets the Switch console's top screen to 60 Hz
(`switch.top_refresh=60`). No Switch game runs faster than 60 fps, so 120 Hz would only cost power. This default is new
🧪 (not yet confirmed on a Thor).

To check it or change it:

1. Settings > Library > Consoles > **Nintendo Switch** > Emulator options > Hardware overrides > **Top screen**.
2. **Refresh rate** shows `60 Hz`.
3. To give Switch games your Settings rate again, step the row until it shows `OS (120 Hz)` (or whatever your Settings
   value is). That clears the console's override, and it stays cleared after updates.
4. To make one Switch game run at 120 Hz anyway, set **Refresh rate** to `120 Hz` on that game's page instead. The game
   wins over the console.

## Example: cap the CPU for Game Boy Advance to save battery

GBA games need very little CPU, so you can lower the clocks for the whole console:

1. Settings > Library > Consoles > **Game Boy Advance** > Emulator options > **Hardware overrides**.
2. Set **Big cores (A715/A710)** to, say, `50%`, and **Prime core (X3)** to `50%` or `Off`.
3. Optionally set **GPU (Adreno 740)** to a lower cap too.
4. Start a game and check it runs at full speed. If it stutters, raise the caps a step.

Every GBA game without its own value now runs with these caps. On a game's page those rows read
`Emulator settings (50%)`. Watch the effect in Settings > Hardware > **Battery**, which breaks battery use down by game
(see [Battery life](Battery-Life)).

## Example: turn Bluetooth off while the screens are off, for one game

This matters only for a game set to keep running with the screens off, for example to listen to its music:

1. Open the game's page: **Start (+)** on the game in its list.
2. Emulator options > Hardware overrides > **Sleep**.
3. Set **Lid / power button** to `Screens off, keep running`.
4. Set **Bluetooth while screens off** to `Off`. Leave **Wi-Fi while screens off** as it is, or set it too.

Now closing the lid or pressing the power button in that game turns the screens off and keeps the game running, with
Bluetooth off. When the screens come back on, Bluetooth comes back and reconnects the devices it had connected. To do
the same for every game instead, use Settings > Hardware > Performance > **Bluetooth while screens off**. See
[Sleep and screens off](Sleep-and-Screens-Off).

## The Performance tile in the in-game menu

You can change a running game's CPU, GPU and screens without leaving it:

1. Press **Home** to open the in-game menu on the bottom screen.
2. Open **Performance** ("CPU, GPU and screens for this game").
3. Pick **CPU and GPU**, **Top screen** or **Bottom screen**. A screen's warmth, tint and contrast are on its **Colour**
   page.
4. Step a value with d-pad left and right; A steps it forward.
5. Leave the page or close the menu. The change applies then, and it's saved as the game's own override, so the next
   launch uses it too.

These are the same values as on the game's settings page. Turning a core type back on (from Off) may need a game
restart, because emulators are tied to the cores that were on when they started.

Status: ✅ checked on a Thor for the GPU cap (raised in a running Switch game, applied without a restart, kept in the
game's overrides). The CPU rows use the same path but haven't been tried on a Thor yet. PPSSPP (PSP), ARMSX2 and
AetherSX2 (PS2) and Flycast (Dreamcast) open their own menus instead of Asgard's, so they don't have this tile; use the
game's settings page for them. See [In-game menu](In-Game-Menu).

## Good to know

- A game's sound EQ override doesn't change your saved EQ. While it's on, Settings' EQ rows show "Set by this game's
  Sound EQ option".
- The gyro costs battery: it keeps the sensor processor awake. Only turn it on for games that use it.
- The bottom screen at 120 Hz looks washed out for now ⚠️; it defaults to 60 Hz.
- OLED Ultra Black applies the next time the top screen turns on.
- The CPU cap and per-game profiles are ✅ in the feature list. The feature list doesn't list a separate status for the per-game
  screen, sleep and EQ rows.
- Which emulator or core a console uses doesn't change these rows: every emulator has them.
