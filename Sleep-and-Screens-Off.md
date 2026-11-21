# Sleep and screens off

Close the lid and come back to the same moment in your game. Or keep something running (music) with the screens dark.

| | How | Game | Battery |
|---|---|---|---|
| **Sleep** | Lid, or power button | Frozen in place | A few % a night |
| **Screens off, keep running** | A per-game setting | Keeps running | Much more than sleep |
| **Screens off now** | **X** in Home | — | Saves the screens' share |
| **Screens off after** | No input for a while | Keeps running | Saves the screens' share |
| **Standby** | Lid or power button while downloading or scraping | Paused | Wi-Fi's share, until it's done and sleeps |

## Sleep and wake

<a href="images/settings-power.jpg"><img src="images/settings-power.jpg" width="640" alt="Settings > Power: Sleep, Restart, Power off"></a>

- **Sleep:** close the lid or press the power button (also **Settings > Power > Sleep**). The power LED turns blue.
- **Wake:** open the lid or press the power button. Controller, Wi-Fi, audio and storage come back by themselves.

A game stays paused through the sleep and doesn't "catch up" the time away. With the lid shut it stays paused through
any wake (a charger plugged in, say), and the Thor goes back to sleep after about 15 seconds.

## Downloads and scrapes finish first

> **New, 🧪:** host-tested, not yet checked on a Thor.

If the Thor is downloading an update or scraping (Scrape this game, Scrape missing, or the
[Library Manager](Library-Manager)) when you close the lid or press the power button, it doesn't sleep yet. It goes
into a **standby**:

- the game pauses, and the screens, touch and stick lights go off, as for sleep;
- Wi-Fi and storage stay on, whatever **Wi-Fi while screens off** says, and the CPU slows down;
- when the last download or scrape is done, the Thor sleeps as usual.

Open the lid or press the power button to end the standby early: everything comes back, and the work carries on.

- The power LED doesn't turn blue until the Thor really sleeps.
- At 15 % battery, off the charger, the Thor sleeps anyway. What was left carries on after it wakes on the charger.
- With no internet, scraping pauses instead of failing every game, and the Thor sleeps at once. It tries again after the
  next wake.
- Settings > Power > Sleep and the power menu's Sleep work the same way.

## What the power button does

<a href="images/settings-performance-sleep.jpg"><img src="images/settings-performance-sleep.jpg" width="640" alt="Settings > Hardware > Performance: sleep mode and radios while the screens are off"></a>

**Settings > Hardware > Performance > Sleep mode:** **Sleep** (default, use this), **Light sleep**, or
**Screen off only** (no suspend).

## Keep a game running with the screens off

For music, or anything you listen to. In the game's or system's **Emulator options > Hardware overrides > Sleep >
Lid / power button**, pick **Screens off, keep running** ([Hardware overrides](Hardware-Overrides)). Asgard Music works
this way.

The lid or power button then turns off the screens, touch and stick lights, and slows the CPU. Open it again and
everything is back at once.

**Wi-Fi while screens off** and **Bluetooth while screens off** (same Performance page, default On) decide whether the
radios stay up meanwhile. On keeps music in Bluetooth headphones; Off saves power, and headphones reconnect on their own
when the screens come back.

## Burn-in protection

<a href="images/settings-display.jpg"><img src="images/settings-display.jpg" width="640" alt="Settings > Hardware > Display: Screens off after"></a>

Both screens are OLED. To avoid burn-in:

- **Settings > Hardware > Display > Screens off after:** 2, 5 (default) or 10 min, or Never. Any button or touch
  wakes them.
- **X** in Home turns both screens off now.

When the screens are off this way, the power button wakes them instead of sleeping.

## Good to know

- Judge sleep drain from a sleep of an hour or more started well below full ([Battery life](Battery-Life)).
- After a wake or boot, the lid is ignored for 10 seconds.
- Charging while asleep, the Thor wakes briefly to stop at the charge limit, and may go a little past it.
- With an external display, the power button blanks the Thor's screen instead of sleeping.
- The power menu in Home's top bar restarts or powers off without asking. **Settings > Power** asks.
- SD card errors after sleep? Report them ([Troubleshooting and logs](Troubleshooting-and-Logs)).
