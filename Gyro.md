# Gyro

The Thor has a gyro and accelerometer, and Asgard can pass them to games for motion aiming, like tilting the console to
aim in Ocarina of Time 3D. The sensor sits inside the Thor's audio/sensor processor (the ADSP), and it only starts when
that processor is given some files from the Thor's own Android partitions. Those files are Qualcomm's and contain your
unit's own sensor calibration, so Asgard can't ship them in the image. You copy them over once, then turn the gyro on
for the games that use it.

| Feature | Status |
|---|---|
| Gyro (DSU / cemuhook) in emulators | ✅ checked on a Thor: Azahar uses it, aiming in Ocarina of Time 3D works |
| Gyro for Steam and SDL games (through the virtual DualSense) | 🧪 new: only tested against a fake, not on a Thor |

## Which games can use it

The gyro is served two ways while it's on:

- As a **DSU (cemuhook) motion server** on the Thor itself. Azahar (3DS) is set up to use it automatically whenever the
  gyro is running. Cemu (Wii U) ships with this server set as its motion source. Dolphin can read a DSU server too, but
  the image doesn't set that up for you.
- As the motion sensor of the **virtual DualSense** that games see, for Steam Input and SDL games 🧪.

Only Azahar has been checked on a Thor.

## How to set it up

You need these from the Thor's Android side (Android stays installed alongside Asgard):

| Copy | From |
|---|---|
| `hexagonrpc.json` | The configuration file of hexagonrpcd, the program that serves the files to the sensor processor |
| `dsp/` | The Thor's `dsp_a` partition |
| `vendor/etc/sensors` | Android's vendor partition |
| `vendor/lib/rfsa/adsp` | Android's vendor partition |
| `odm/etc` | Android's odm partition |
| `persist/sensors` | Android's persist partition; this must be a writable copy |
| `socinfo/` | The chip's identification information |

1. Gather the files above into one folder on your PC, keeping these relative paths.
2. Copy that folder to the Thor as `/storage/.config/asgard/sensors-root/`. Over Samba, that's the **config** share,
   folder `asgard`, new folder `sensors-root`. Files or SSH work too.
3. Restart the Thor. The sensor service starts only when `sensors-root/hexagonrpc.json` is there, so nothing happens
   (and nothing breaks) until the files are in place.
4. Turn the gyro on for a game (below) and try it.

There's no guided tool for collecting these files yet, and the exact steps to pull them out of Android depend on your
setup (reading these partitions may need root access in Android). The developer docs'
[Gyro: ADSP sensors root](https://github.com/AsgardOperationSystem/asgardos/blob/main/docs/development.md#gyro-adsp-sensors-root)
section is the reference list. Never share your copy: it holds your unit's calibration.

## How to turn the gyro on for a game

The gyro is off for every game unless you turn it on, because it keeps the sensor processor awake and costs battery.

For one game:

1. In the game list, press **Start (+)** on the game (or Select (−) > Game settings).
2. Emulator options > **Hardware overrides** > **Gyro (motion sensors)** > `On`.

For every game on a console (for example all 3DS games):

1. Settings > Library > Consoles > *console* > Emulator options > Hardware overrides > **Gyro (motion sensors)** >
   `On`.

A game's own setting wins over its console's. Set a game to `Off` to leave it out. More on how this layering works:
[Hardware overrides](Hardware-Overrides).

The gyro runs only while that game runs, and stops when it ends.

## The gyro in Asgard Home

<a href="images/settings-performance.jpg"><img src="images/settings-performance.jpg" width="640" alt="Settings > Hardware > Performance, with the Gyro switch"></a>

Settings > Hardware > Performance > **Gyro** turns the motion sensors on while you're in the menu. It doesn't affect
games: they use their own Gyro setting. Leave it off unless you need it; it uses more battery.

## Good to know

- Without `sensors-root/`, the sensor service simply doesn't start, and turning a Gyro row on has no effect.
- If the axes feel wrong in a game, the mapping can be changed with `asgard.motion_map` in `system.cfg` (default
  `-y,z,-x`, measured on a Thor). The DualSense side has its own, `asgard.motion_map_pad`, whose signs haven't been
  checked yet.
- The sensor service is stopped for sleep, and whether it always comes back after a sleep hasn't been fully checked. If
  the gyro stops working after a sleep, see [Troubleshooting and logs](Troubleshooting-and-Logs); the service's log is
  `/var/log/thor-sensorspd.log`.
- Battery: while the gyro runs, the sensor processor wakes about 185 times a second instead of about 10. See
  [Battery life](Battery-Life).
