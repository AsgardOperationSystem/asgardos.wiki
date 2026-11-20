# Sleep and screens off

Close the lid and come back later to the same moment in your game. Asgard puts the Thor into a real deep sleep
(s2idle, with the game still loaded), and it also has ways to just turn the screens off while something keeps running,
such as music. This page explains the difference, what happens to a running game, the radios, waking up, and the
burn-in protection for the OLED screens.

Marks used here: **new** means built and tested on a computer, but not yet confirmed on a real Thor.

## Sleep, screens off and idle blank compared

| | What it is | Game | Battery |
|---|---|---|---|
| **Sleep** (lid or power button) | The whole chip sleeps | Frozen in place | About 20–30 mA (measured on one unit) |
| **Screens off, keep running** (a per-game setting) | Screens off, the Thor stays awake | Keeps running (music keeps playing) | Much more than sleep |
| **X in Asgard Home** | Both screens off, nothing else changes | — | Saves the screens' share only |
| **Screens off after** (idle timeout) | Screens off after a time without input | Keeps running | Saves the screens' share only |

## How to sleep and wake the Thor

- **Sleep:** close the lid, or press the power button. Also: the power button in Asgard Home's top bar > **Sleep**, or
  **Settings > Power > Sleep**.
- **Wake:** open the lid, or press the power button.

While it goes to sleep, the screens go dark and the power LED turns blue. If you open the lid again in the seconds it
takes to go down, the sleep is cancelled (or the Thor wakes right after).

After a wake, the controller, Wi-Fi, audio and storage come back with no reboot. If the controller stream stalled,
Asgard re-probes the pad on its own.

## What happens to a running game

- The game stays loaded and paused through the sleep. Emulators don't "catch up" the time you were away.
- With the lid shut, the game stays stopped through any wake (for example plugging in the charger), and continues only
  when you open the lid. **New:** that it stays silent through every lid-shut wake, including a sleep that was cut
  short, is host-tested but not yet confirmed on a Thor.
- A wake with the lid shut, from plugging or unplugging the cable or from the charge limit, goes back to sleep on its
  own after about 15 seconds.

## How to choose what the power button does

<a href="images/settings-performance-sleep.jpg"><img src="images/settings-performance-sleep.jpg" width="640" alt="Settings > Hardware > Performance: sleep mode and radios while the screens are off"></a>

**Settings > Hardware > Performance > Sleep mode** ("What the power button does"):

| Choice | What it does |
|---|---|
| Sleep (default) | Deep sleep. Use this. |
| Light sleep | A lighter suspend mode. |
| Screen off only | No suspend: the screens go off and the Thor stays awake. |

## How to keep a game running with the screens off

Use this for music, or anything you want to listen to with the screens dark. It's a per-game or per-system setting:
in the game's or system's settings, open **Emulator options > Hardware overrides > Sleep > Lid / power button** and
pick **Screens off, keep running** (the other choice is **Suspend**). See [Hardware overrides](Hardware-Overrides).
Asgard Music plays with the screens off this way.

While that game runs, closing the lid or pressing the power button:

- turns off both screens and touch,
- takes the big and prime cores offline and caps the little cores,
- turns off the stick lights,
- turns off Wi-Fi and/or Bluetooth if they're set to Off for screens off (below).

Opening the lid or pressing the power button again lights the screens at once, then puts back the radios, the cores
and the lights.

## Radios while the screens are off

**Settings > Hardware > Performance** has **Wi-Fi while screens off** and **Bluetooth while screens off** ("For games
that keep running"). Both default to On. A system or game can set its own in Hardware overrides > Sleep, and that
wins.

- **On:** the radio stays up. Checked on a Thor: music kept playing in Bluetooth headphones with the lid closed, with
  no stutter.
- **Off:** the radio goes off with the screens and comes back with them. Bluetooth headphones that were connected
  reconnect with no button press (checked on a Thor).

Turning Bluetooth off with headphones connected can take about 12 seconds. The screens still light at once if you open
the lid during that time.

These settings only matter for games that keep running. In real sleep the whole chip sleeps.

## Burn-in protection (idle blank)

Both screens are OLED, so a static picture left for hours can burn in. Asgard helps in three ways:

- **Screens off after** in **Settings > Hardware > Display** ("Without input (OLED care)"): 2 min, 5 min (default),
  10 min, or Never. Any button, touch or real stick movement turns them back on; small stick jitter doesn't count.
- **X in Asgard Home** turns both screens off right away. Any button then only wakes them.
- **OLED Ultra Black** for the top screen (**Settings > Hardware > Display > Top screen**) gives deeper blacks. It
  applies after the screen turns off and on.

When the screens are off this way, the power button wakes them rather than putting the Thor to sleep.

## Good to know

- **Sleep drain:** about 20–30 mA on one measured unit, roughly 0.3 % of the battery an hour. Getting below about
  22 mA is still being worked on. Readings right after a full charge look lower than they really are, so judge a sleep
  of an hour or more started well below full. See [Battery life](Battery-Life).
- **After a wake or boot,** the Thor ignores the lid for 10 seconds. If you close it right after waking, it can also
  take up to about 15 seconds more before it sleeps, while Wi-Fi settles.
- **Charging while asleep:** the Thor wakes briefly to stop at the charge limit, then sleeps again. It may go a little
  past the limit.
- **With an external display attached,** the power button blanks the Thor's own screen instead of sleeping.
- **The fan** is switched off during sleep whatever mode it's in, and comes back after.
- **SD card:** it runs in a fast mode that Android keeps off as unstable. If you see SD card errors after sleep,
  report them ([Troubleshooting and logs](Troubleshooting-and-Logs)).
- **The power menu** in Home's top bar restarts or powers off without asking first. **Settings > Power** asks.
