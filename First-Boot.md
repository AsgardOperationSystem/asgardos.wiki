# First boot

This page covers a fresh card's first start, the defaults Asgard comes up with, and the few things to set up before
you play: the root password, Wi-Fi, a way in from your PC, the sticks and RetroAchievements. Most of it can be done on
the Thor alone. If you'd rather set it all up once from a PC, put it in [asgard.yml](Asgard-yml) before the first boot.

## What happens on the first boot

1. The Thor boots from the card (see [Install](Install), step 3).
2. Asgard grows the card's storage partition (`STORAGESD`) to fill the rest of the card. This happens once, takes a
   moment, and ends with a restart on its own. **Don't power off while it runs.**
3. Asgard Home starts on both screens. There's no setup wizard: everything below is in Settings.

If you put an [asgard.yml](Asgard-yml) on the card, it's applied on this boot, before Wi-Fi, SSH and Home start.

## The defaults

What a fresh install starts with, and where to change it:

| Setting | Default | Where to change it |
|---|---|---|
| Root password | `asgardos` (public) | `setrootpass` over SSH, or `root: password:` in asgard.yml |
| Wi-Fi | Off | Settings > Hardware > Network > Wi-Fi |
| SSH, Samba, Syncthing | Off | Settings > Hardware > Network |
| USB connection | Off | Settings > Hardware > Network > USB connection |
| Device name | `SM8550` | Settings > General > Device name |
| Time zone | America/New_York | Settings > General > Date & time > Time zone |
| Charge limit | 80 % | Settings > Hardware > Performance > Charge limit |
| RetroAchievements | Off, not signed in | Settings > Achievements |
| Stick calibration | None: the driver's own range | Settings > Hardware > Calibration |
| Gyro | Off until you add the sensor files | See [Gyro](Gyro) |

## How to open Settings

<a href="images/settings-general.jpg"><img src="images/settings-general.jpg" width="640" alt="Settings, General page"></a>

Press **Start (+)** in Home. (With a game selected, Start opens that game's settings instead; go back to the consoles
with B first.) A gear button beside the power button in the top bar opens Settings by touch too. That button
is new and not yet confirmed on a Thor.

In Settings, Up and Down pick a category on the left (General, Appearance, Library, Achievements, Hardware, About,
Power). A or Right enters it. Left and Right change a value, A opens or runs a row, B goes back, and Start closes
Settings. Text, such as a Wi-Fi password, is typed on the on-screen keyboard.

More: [Settings overview](Settings-Overview).

## How to connect to Wi-Fi

1. Open Settings > **Hardware** > **Network** > **Wi-Fi**.
2. Turn **Wi-Fi** on.
3. Choose **Scan for networks**, pick yours, and type its password.

The row then says "Connected to" your network. Back on the Network page, the **IP address** row shows the Thor's
address, which you need for SSH and Samba. Details: [Network and remote access](Network-and-Remote-Access).

## How to get to SSH

SSH is off on a fresh install. Turn it on in Settings > Hardware > Network > **SSH**, then connect from your PC in one
of two ways:

- **Over Wi-Fi:** `ssh root@<thor-ip>`, with the address from the **IP address** row.
- **Over a USB cable:** set **USB connection** (same page) to *Network*, plug the Thor into your PC, then
  `ssh root@169.254.170.2`. Your PC gets its address from the Thor on its own.

The login is `root` with the root password.

No PC? The **Terminal** tool in Home's Tools opens a shell on the Thor itself, with a keyboard on the bottom screen.
It's new and not yet fully checked on a Thor.

## How to change the root password

The root password is `asgardos` out of the box. It's public, and SSH, Samba and the Syncthing web page all use it.
Change it before you turn any of them on outside a network you trust.

- Over SSH (or in Terminal), run `setrootpass <new password>`, or
- set it in [asgard.yml](Asgard-yml) (`root:` / `password:`). It applies on the next boot.

Use `setrootpass`, not `passwd`. Every boot applies the saved root password to the root login, Samba and Syncthing, so
a password set with `passwd` alone is gone after a restart. Settings has no row for the password yet.

## How to set up the sticks

<a href="images/settings-calibration.jpg"><img src="images/settings-calibration.jpg" width="640" alt="Settings > Hardware > Calibration"></a>

A fresh install has no stick calibration: the sticks run on the driver's own range, with no dead zone. If a stick
drifts or doesn't reach its edges, calibrate it:

- Settings > Hardware > **Calibration**: **Left stick**, **Right stick**, **Left trigger** and **Right trigger**, one at
  a time, then **Test controls**. This is new and not yet confirmed on a Thor.
- If you calibrated this Thor before, put its values in [asgard.yml](Asgard-yml#stick-calibration) and every fresh
  install starts with them. Also new and not yet confirmed on a Thor.

Touch calibration for each screen is on the same page. Details: [Calibration](Calibration).

## How to set up RetroAchievements

1. Settings > **Achievements**: turn **RetroAchievements** on.
2. **Account**: your retroachievements.org username and password, for unlocking in games.
3. **Web API key**: from retroachievements.org > Settings > Keys. Home needs it for the trophy lists.

You can also put all three in [asgard.yml](Asgard-yml). Details, hardcore mode and the other options:
[RetroAchievements](RetroAchievements).

## Other things worth doing

- **Set the time zone:** Settings > General > Date & time > **Time zone**. The clock itself comes from the internet
  (**Automatic date & time**) once Wi-Fi is up.
- **Name the Thor:** Settings > General > **Device name**. It applies after a restart.
- **Add games:** see [Storage and files](Storage-and-Files).
- **Gyro:** copy the sensor files from Android once. See [Gyro](Gyro).

## Good to know

- Nothing personal is in the image, so a fresh card always starts from these defaults. [asgard.yml](Asgard-yml) is
  how you skip the setup on every new card.
- A value you change on the Thor stays. A later boot with asgard.yml never overwrites it.
- SSH, Samba and Syncthing share one password, so once one is on, change the default.
