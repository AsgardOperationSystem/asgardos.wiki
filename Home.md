# Asgard OS wiki

Asgard OS is a Linux gaming OS for the **AYN Thor**: both screens used, its own frontend (Asgard Home), and the
emulators set up for the Thor's hardware. It's a fork of [ROCKNIX](https://rocknix.org).

These pages are for people using Asgard on a Thor. They say how to do things, and how sure we are that each one works:
a feature marked **new** is built and tested on a computer but not yet confirmed on a real Thor. What works today, in
one table, is in the [feature list](https://github.com/AsgardOperationSystem/asgardos/blob/main/docs/features.md); what Asgard
promises is in [SPEC.md](https://github.com/AsgardOperationSystem/asgardos/blob/main/SPEC.md).

> **Experimental.** Asgard is built and tested by one person on one AYN Thor Pro. Read [Install](Install) whole,
> including its recovery section, before you start.

<a href="images/home-consoles.jpg"><img src="images/home-consoles.jpg" width="440" alt="Asgard Home on both screens"></a>
<a href="images/settings-hardware.jpg"><img src="images/settings-hardware.jpg" width="440" alt="Settings > Hardware"></a>

## Getting started

| Page | What's in it |
|---|---|
| [Install from stock Android](Install-From-Android) | A Thor that still runs AYN's Android: back up, put OpenABL on it, go back to stock |
| [Install](Install) | OpenABL, writing the SD card, installing to internal storage, updates, recovery |
| [First boot](First-Boot) | What happens on a fresh card, and the first things to set up |
| [asgard.yml](Asgard-yml) | Your Wi-Fi, logins, keys and calibration in one file, outside the image |
| [Network and remote access](Network-and-Remote-Access) | Wi-Fi, USB network, SSH, Samba, Syncthing, VPN |
| [Storage and files](Storage-and-Files) | Where games go, the SD card, the Files app |

## Using Asgard

| Page | What's in it |
|---|---|
| [Home screen](Home-Screen) | Asgard Home: tabs, buttons, reordering, swapping screens |
| [Library and games](Library-and-Games) | Adding games, systems, scraping art, the game menu |
| [In-game menu](In-Game-Menu) | Save, load, screenshot, quit, performance and sound while playing |
| [Thor Panel](Thor-Panel) | The AYN button: quick toggles, fan, volume and brightness |
| [Dual screens](Dual-Screens) | How both screens are used, DS and 3DS, per-screen colour and refresh rate |
| [Cheats](Cheats) | Picking cheats per game |
| [RetroAchievements](RetroAchievements) | Signing in, the trophies tab, hardcore mode |

## Settings

| Page | What's in it |
|---|---|
| [Settings overview](Settings-Overview) | Every Settings page and row, and where it's explained |
| [Emulator and game settings](Emulator-and-Game-Settings) | Default emulator and core, options per system and per game |
| [Hardware overrides](Hardware-Overrides) | CPU, GPU, fan, screens, radios and sound per system or per game |
| [Calibration](Calibration) | Touch screens, sticks and triggers |
| [Gyro](Gyro) | Setting up the gyro |
| [Supported emulators](Supported-Emulators) | Which emulator runs which system |

## Power and devices

| Page | What's in it |
|---|---|
| [Battery life](Battery-Life) | Making a charge last, charge limit, battery report |
| [Sleep and screens off](Sleep-and-Screens-Off) | Sleeping, screens off, what happens to a running game |
| [Audio and EQ](Audio-and-EQ) | Outputs, volume, speaker and headphone EQ |
| [Bluetooth](Bluetooth) | Headphones and controllers, their battery and codec |
| [Troubleshooting and logs](Troubleshooting-and-Logs) | Logs, common problems, known issues, reporting a bug |

**About the pictures:** they come from a Thor running Asgard, rendered by Asgard Home itself. The network name, IP
address and Bluetooth device in them are examples; on your Thor they show your own.

Found a mistake on a page, or something that doesn't work as written?
[Open an issue](https://github.com/AsgardOperationSystem/asgardos/issues).
