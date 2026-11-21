# Troubleshooting and logs

Asgard keeps a record on the device: an event log, a report for every boot that froze, and a log for every game that
failed. Fixes for common problems first, then the logs and how to report a bug.

## Common problems

| Problem | Fix |
|---|---|
| Cursor moves by itself, stick drift | Calibrate the stick ([Calibration](Calibration)) |
| Touch off target | Calibration > **Touch screen** |
| No sound | Volume; unplug headphones; check Bluetooth ([Audio and EQ](Audio-and-EQ)) |
| EQ change not heard | "Saved: heard from the next game": it applies next game |
| Wi-Fi gone after sleep | Wait ~15 s, then Wi-Fi off and on in Settings > Hardware > Network |
| Headphones don't reconnect | Their page in Bluetooth > **Connect** ([Bluetooth](Bluetooth)) |
| Controller dead after waking | Wait a few seconds; else **Settings > Power > Restart** |
| Black screen at game start | Game settings > **Delete shader cache** |
| Game won't start | Try another emulator or core; `.nsz` isn't supported |
| Game hangs | Home > **Exit > Quit and save log** |
| 3DS game freezes the Thor | Set its resolution to 2× |
| Battery stops at 80 % | That's the charge limit ([Battery life](Battery-Life)) |
| Screens went dark | Idle timeout: press any button |
| Thor froze | Hold power to turn it off, start it again: the freeze report is written then |

## Save a hung game's log

<a href="images/game-menu-exit.jpg"><img src="images/game-menu-exit.jpg" width="465" alt="In-game menu > Exit > Quit and save log"></a>

Home > **Exit > Quit and save log** quits the game and keeps its log and a crash dump.

## Where the logs are

| What | Where |
|---|---|
| Event log (warnings, errors, Wi-Fi, sleep) | `/storage/.config/thor/logs/events.log` |
| Freeze reports (newest 10) | `/storage/.config/thor/freezes/` |
| Failed games' logs (newest 20) | `/storage/.config/thor/crashes/` |
| Core dumps | `/storage/.cache/cores` |
| The current game's launch log | `/var/log/exec.log` |
| Previous boot's system log | `journalctl -D /storage/.cache/asgard-journal.prev` |
| Battery, every 30 s | `/storage/battery-log.csv` |
| Controller re-probes / charging asleep | `/storage/pad-fix.log`, `/storage/charge-fix.log` |

## Copy them to a computer

<a href="images/settings-network.jpg"><img src="images/settings-network.jpg" width="640" alt="Settings > Hardware > Network: IP address, SSH, Samba"></a>

Turn on **Samba** or **SSH** in **Settings > Hardware > Network**, where the **IP address** row is too.

- **Samba:** the **config** share > `thor` folder. The **logs** share is `/var/log`.
- **SSH** (user `root`, password `asgardos` until you change it):

  ```
  scp -r root@<thor-address>:/storage/.config/thor ./thor-logs
  ssh root@<thor-address> tail -f /storage/.config/thor/logs/events.log
  ```

## Report a bug

<a href="images/settings-about.jpg"><img src="images/settings-about.jpg" width="640" alt="Settings > About: version, commit and build date"></a>

Open an issue at <https://github.com/AsgardOperationSystem/asgardos/issues>, one problem each, with:

1. What happened, what you expected, and the steps to repeat it.
2. The version from **Settings > About**.
3. The game, system and emulator, and the date and time.
4. The logs: `events.log`, the freeze report or the game's log.

Read the logs before posting: they can hold network, device and Bluetooth names.

## Known issues

Already known; new details still help.

- **Screens:** the bottom screen washes out at 120 Hz (it stays at 60); the top screen sometimes hangs at game launch;
  the bottom screen can flicker; the screen filter doesn't reach Amiberry, VICE, gopher64, Yaba Sanshiro, ares,
  DuckStation, SkyEmu, OpenBOR, BigPEmu.
- **Games:** 3DS games can freeze at auto resolution (use 2×); PPSSPP, ARMSX2, AetherSX2 and Flycast have their own
  menu instead of Asgard's; Switch `.nsz` isn't supported; Gen1 Recomp runs under XWayland; the GPU sometimes logs a
  harmless "fenced register write".
- **Power:** watch for SD card errors after sleep.
- **Home:** English only; scraping uses libretro thumbnails; the top bar's power menu doesn't ask first; an option row
  can say "Default" when an all-systems value applies; some motion plays with Animations off; the root password
  changes only over SSH or in [asgard.yml](Asgard-yml).

What works, feature by feature: [feature list](https://github.com/AsgardOperationSystem/asgardos/blob/main/docs/features.md).
