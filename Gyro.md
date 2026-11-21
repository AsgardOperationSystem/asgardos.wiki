# Gyro

The Thor's gyro and accelerometer let games use motion aiming: tilt the Thor to aim. Asgard sets it up on its own;
you just turn it on for the games that use it.

## Which games can use it

- **3DS (Azahar)** and **Wii U (Cemu)**: through Asgard's motion server (DSU / cemuhook), set up for you.
- **Dolphin** can read the same server, but you point it there yourself (`127.0.0.1`, port `26760`).
- **Steam and SDL games**: as the motion sensor of the virtual DualSense 🧪.

## Setup: none 🧪

The sensor needs files that only Android has: Qualcomm's DSP libraries and your unit's own calibration, which Asgard
can't ship. Android stays on the Thor next to Asgard, so at the first boot Asgard reads them from Android's partitions
(read-only, Android is never changed) and keeps a copy in `/storage/.config/asgard/sensors-root/`. This is new in
Asgard 0.0.1: on an older build, copy that folder over by hand as the developer docs below describe.

If you removed Android, copy that folder from a backup instead; the developer docs'
[Gyro: ADSP sensors root](https://github.com/AsgardOperationSystem/asgardos/blob/main/docs/development.md#gyro-adsp-sensors-root)
list what's in it. Never share it: it holds your unit's calibration.

## Turn it on for a game

<a href="images/hardware-overrides.jpg"><img src="images/hardware-overrides.jpg" width="640" alt="Hardware overrides, with Gyro (motion sensors)"></a>

It's off by default, because it keeps a sensor processor awake and costs battery.

- **One game:** **+** on the game > Emulator options > **Hardware overrides** > **Gyro (motion sensors)** > On.
- **A whole console:** Settings > Library > Consoles > *console* > Emulator options > Hardware overrides > **Gyro**.

A game's setting beats its console's ([Hardware overrides](Hardware-Overrides)). The gyro runs only while that game
runs.

**Settings > Hardware > Performance > Gyro** turns it on in Home's menus only; games use their own setting.

## Good to know

- Axes wrong in a game? Set `asgard.motion_map` in `system.cfg` (default `-y,z,-x`); the DualSense has its own,
  `asgard.motion_map_pad` 🧪.
- Gyro gone after a sleep? See [Troubleshooting and logs](Troubleshooting-and-Logs). Logs:
  `/var/log/thor-sensorspd.log`, and `/var/log/asgard-sensors-root.log` for the first-boot setup.
