# Troubleshooting and logs

A handheld has no terminal in front of it when something goes wrong, so Asgard keeps a record on the device: an event
log of warnings and errors, a report for any boot that froze, and a log for every game that failed. This page says
where those are, how to copy them to a computer, how to fix the common problems, how to report a bug, and what's
already known not to work.

Marks used here: **new** means built and tested on a computer, but not yet confirmed on a real Thor.

## Where the logs are

| What | Where on the Thor | Kept |
|---|---|---|
| Event log: warnings, errors, kernel problems, Wi-Fi and sleep events | `/storage/.config/thor/logs/events.log` (older part: `events.log.1`) | Rotates at 2 MB |
| Freeze reports: one for each boot that never shut down cleanly (a freeze, a crash reboot, a dead battery) | `/storage/.config/thor/freezes/` | Newest 10 |
| Game logs: a game that failed to start or crashed, or one you quit with **Quit and save log** | `/storage/.config/thor/crashes/` | Newest 20 |
| Core dumps of crashed programs | `/storage/.cache/cores` (or `coredumpctl` over SSH) | |
| The previous boot's system log | `journalctl -D /storage/.cache/asgard-journal.prev` over SSH | One boot |
| The current game's launch log | `/var/log/exec.log` (replaced at each launch) | One launch |
| Battery log, one line every 30 s | `/storage/battery-log.csv` | Rotates at 5 MB |
| Controller re-probes after waking | `/storage/pad-fix.log` | |
| Charging while asleep | `/storage/charge-fix.log` | |

The event log doesn't record everything: for example, screen focus changes aren't logged.

## How to copy the logs to a computer

**Over Samba (file sharing).** Turn on **Samba** in **Settings > Hardware > Network**. On your computer, open the
Thor's **config** share: the logs are in its `thor` folder. The **logs** share holds `/var/log`, with the current
game's launch log. See [Network and remote access](Network-and-Remote-Access).

**Over SSH.** Turn on **SSH** in the same place. The user is `root`; the default password is `asgardos` (change it:
see [Network and remote access](Network-and-Remote-Access)). From your computer:

```
scp -r root@<thor-address>:/storage/.config/thor ./thor-logs
```

To read the event log live while you reproduce a problem:

```
ssh root@<thor-address> tail -f /storage/.config/thor/logs/events.log
```

Find the Thor's address in **Settings > Hardware > Network** (the **IP address** row).

**If the Thor froze:** hold the power button to turn it off, then start it again. The freeze report for that boot is
written at the next start.

## Common problems

| Problem | Fix |
|---|---|
| The cursor moves on its own in Home, or a row changes by itself | A stick rests off centre. Calibrate it: **Settings > Hardware > Calibration**, pick the stick, follow the steps, then check with **Test controls**. See [Calibration](Calibration). |
| Stick drift in games | Same: calibrate the stick. The in-Settings stick and trigger calibration is **new**. |
| Touch is off target | **Settings > Hardware > Calibration > Touch screen (top)** or **(bottom)**. |
| No sound | Check the volume. Unplug headphones (the jack takes the sound). Check Bluetooth: connected headphones get the sound, and when they drop it moves to the speakers. See [Audio and EQ](Audio-and-EQ). |
| An EQ change isn't heard | If it said "Saved: heard from the next game", it applies from the next game. |
| No menu clicks | **Settings > Hardware > Audio > Menu sounds** may be off. |
| Wi-Fi is gone after sleep | Give it up to about 15 seconds after waking. If it doesn't come back, switch Wi-Fi off and on in **Settings > Hardware > Network > Wi-Fi**. If it keeps happening, report it with the event log, which records Wi-Fi and sleep events. |
| Headphones don't reconnect after sleep or screens off | Open the device in **Settings > Hardware > Network > Bluetooth** and pick **Connect**. See [Bluetooth](Bluetooth). |
| Controller doesn't respond after waking | Asgard re-probes it automatically; wait a few seconds. If it stays dead, restart the Thor (**Settings > Power > Restart**) and report it with `/storage/pad-fix.log`. |
| A game shows a black screen at start | Open the game's settings (Start on the game, or Select > **Game settings**) and pick **Delete shader cache**. It's rebuilt on the next launch. |
| A game won't start | Try another emulator or core on the game's settings page. Check its log in `/storage/.config/thor/crashes/`. Switch `.nsz` files aren't supported. |
| A game hangs | Press Home, then **Exit > Quit and save log**. It keeps the game's log and a core dump for a bug report. |
| A 3DS game freezes the Thor | Alpha Sapphire at auto resolution freezes it: set the resolution to 2×. |
| The battery stops at 80 % | That's the charge limit. Change it in **Settings > Hardware > Performance > Charge limit**. See [Battery life](Battery-Life). |
| The screens went dark | They turn off after a time without input. Press any button. |

## How to report a bug

Open an issue at <https://github.com/AsgardOperationSystem/asgardos/issues>. Include:

1. **What happened, and what you expected.** One problem per issue.
2. **How to make it happen again**, step by step, if you can.
3. **Your Asgard version:** **Settings > About** shows the version, commit and build date.
4. **The game, system and emulator**, if it happened in a game.
5. **When it happened** (date and time), so it can be found in the logs.
6. **The logs:** `events.log` from around that time, the freeze report if the Thor froze, the game's log from
   `crashes/` if a game failed. Attach them as files.
7. Whether it happens every time or only sometimes, and after sleep or not.

Before you post, read the logs through: they can contain your Wi-Fi network names, your device name and Bluetooth
device names and addresses. Remove anything you don't want public.

## Known issues

These are known and recorded. You don't need to report them again, but new details help.

**Screens**
- The bottom screen's colours wash out at 120 Hz (about 1.8× brighter, roughly half the saturation). It stays at
  60 Hz by default until this is fixed.
- The top screen sometimes hangs when a game launches. It's rarer than it was, but not proven gone.
- The bottom screen can flicker.
- The screen filter setting doesn't reach every emulator yet: Amiberry and VICE are next, and gopher64, Yaba Sanshiro,
  ares, DuckStation, SkyEmu, OpenBOR and BigPEmu keep their own scaling.

**Games and emulators**
- 3DS (Azahar): Alpha Sapphire at auto resolution freezes the Thor; use 2×.
- PSP, PS2 and Dreamcast (PPSSPP, ARMSX2, AetherSX2, Flycast) open their own menus, so their in-game menu has no
  Performance tile. Set their CPU and GPU caps in Settings.
- Switch (Eden): `.nsz` files aren't supported.
- Gen1 Recomp gets no input on native Wayland, so it runs under XWayland.
- The GPU occasionally logs a "fenced register write" error. No hang has been seen from it; it's being watched.

**Power**
- Sleep draws about 22 mA at best on one measured unit (about 0.3 % an hour). Lower is still being worked on.
- The SD card runs in a fast mode that Android keeps off as unstable. Watch for SD card errors after sleep, and report
  them.

**Home and settings**
- English only: Asgard Home has no translations.
- Scraping uses libretro thumbnails. ScreenScraper stays off until a developer ID is set.
- The power menu in Home's top bar restarts or powers off without asking first. **Settings > Power** asks.
- A per-game or per-system option row can say "Default" when a value set for every system actually applies.
- Some movement in Home (the grid's scroll, the card settling) still plays with Animations off.
- The battery report gives an average current even for an activity only one sample long. Trust rows that cover
  several minutes.
- The root password can only be changed over SSH or in `asgard.yml`, not in Settings
  ([Asgard.yml](Asgard-yml)).

**Not tried on a Thor yet**
- Pairing a controller from Settings, and controller battery levels.
- Features marked **new** on these pages: see the
  [feature list](https://github.com/AsgardOperationSystem/asgardos/blob/main/docs/features.md) for the full list.
