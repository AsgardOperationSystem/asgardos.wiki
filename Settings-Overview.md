# Settings overview

Asgard Home's Settings is where you set up the Thor without a keyboard or a PC. It opens on the bottom screen: categories
on the left, rows on the right. This page lists every category and every row, says in one line what each does, and
links to the page that explains it in detail. The labels here are the ones on the screen.

A 🧪 next to a row means the feature is new: it's built and tested off the device, but not yet confirmed on a real
Thor. ⚠️ means it works with a known limit. Rows with no mark are features the feature list shows as working, or rows it
doesn't list on their own.

## How to open Settings

<a href="images/settings-general.jpg"><img src="images/settings-general.jpg" width="640" alt="Settings, General page"></a>

- Press **Start (+)** anywhere in Asgard Home, except inside a game list.
- Inside a game list, **Start (+)** opens that game's own settings instead (see
  [Emulator and game settings](Emulator-and-Game-Settings)).
- Tap the **gear** beside the power button in the top bar 🧪.
- From the in-game menu, the **Wi-Fi and Bluetooth** tile opens Settings' Wi-Fi and Bluetooth pages, drawn as the menu 🧪
  (see [In-game menu](In-Game-Menu)).

## How to move around

| Button | What it does |
|---|---|
| D-pad up / down | Move between categories, or between rows |
| D-pad right or A | Go from the categories into the rows |
| A | Open a page, flip a switch, run an action, or step a value forward |
| D-pad left / right | Step a value (on rows that show `‹ value ›`) |
| B (or d-pad left on a row without a value) | Back one page, then back to the categories |
| B on the categories, or Start | Close Settings |

Touch works too: tap a category or a row, and tap **×** in the top-right corner to close. LB and RB don't do anything in
Settings.

Rows come in five kinds: a **chevron** opens a page or runs an action, a **switch** turns something on or off, a
**`‹ value ›`** steps through choices, and plain rows only show information. Restart, Power off, installing an update
and anything that forgets or resets something ask you to confirm first.

## General

| Row | What it does |
|---|---|
| Profile | Shows the device name, your RetroAchievements sign-in and whether ScreenScraper is set up. See [RetroAchievements](RetroAchievements). |
| Device name | Changes the Thor's network name with the on-screen keyboard. Applies after a restart. |
| Date & time | Automatic date & time (from the internet), Time zone, and Date, Hour and Minute when set by hand. |
| Emulator options | Opens the list of consoles: emulator, core and options per console. Same page as Library > Consoles. See [Emulator and game settings](Emulator-and-Game-Settings). |

## Appearance

<a href="images/settings-appearance.jpg"><img src="images/settings-appearance.jpg" width="640" alt="Settings > Appearance"></a>

| Row | What it does |
|---|---|
| Accent colour | Aurora, Sunset, Mint or Gold: the selection glow and highlights. |
| Animations | Turns the motion when moving and opening on or off. |

## Library

| Row | What it does |
|---|---|
| Consoles | Emulator and core for each system, and each system's Emulator options. See [Emulator and game settings](Emulator-and-Game-Settings). |
| Rescan library | Looks for new or removed games. See [Library and games](Library-and-Games). |

## Achievements

| Row | What it does |
|---|---|
| RetroAchievements | Turns achievements on in supported emulators. |
| Hardcore mode | No savestates, rewind or cheats; earns hardcore unlocks. |
| Leaderboards, Rich presence, Encore mode, Challenge indicators, Screenshot on unlock, Unofficial achievements | One switch each for RetroAchievements' options. |
| Account | Signs you in with your username and password. |
| Web API key | Needed for the trophy lists. Get it from retroachievements.org > Settings > Keys. |

Details: [RetroAchievements](RetroAchievements).

## Hardware

<a href="images/settings-hardware.jpg"><img src="images/settings-hardware.jpg" width="640" alt="Settings > Hardware"></a>

Hardware holds most of the device's settings, split into pages.

### Audio

<a href="images/settings-audio.jpg"><img src="images/settings-audio.jpg" width="640" alt="Settings > Hardware > Audio"></a>

| Row | What it does |
|---|---|
| Menu sounds | Clicks when moving and selecting. |
| Menu sound volume | Quiet, Medium or Loud. |
| Volume | Speaker and headphones, 0–100 %. |
| Speaker EQ | Thor tuning, Joey (Retro Handhelds) or Off. |
| Headphone EQ | Thor tuning, Off, or one of your saved AutoEQ profiles. |
| Find your headphones / Your headphones | Search AutoEQ by headphone model (needs internet), or pick a profile you saved. |
| Bass, mid and treble 🧪 | ±6 dB for the speaker and the headphones, on top of their EQ. |
| Charger sounds | A chime when the charger is plugged in or out. |

Details: [Audio and EQ](Audio-and-EQ).

### Display

<a href="images/settings-display.jpg"><img src="images/settings-display.jpg" width="640" alt="Settings > Hardware > Display"></a>

| Row | What it does |
|---|---|
| Separate screen brightness | Set the top and bottom screens on their own. |
| Brightness | Both screens together (hidden when brightness is separate). |
| Screens off after | 2 min, 5 min, 10 min or Never without input, to protect the OLED panels. |
| Top screen | Brightness (when separate), Refresh rate, Warmth, Tint, Contrast and OLED Ultra Black. |
| Bottom screen | Brightness (when separate), Refresh rate ⚠️ (120 Hz looks washed out for now), Warmth, Tint, Contrast, and RetroArch games (save-state and brightness controls on the bottom screen, or Off). |
| Stick lights | Mode (Off, Colour, Battery level), Brightness, and a colour for each stick. |
| Screen filter | How games are scaled to the screens: Bilinear, Nearest neighbour, Sharp bilinear or FSR. A system's or game's own choice wins. |

Details: [Dual screens](Dual-Screens), [Hardware overrides](Hardware-Overrides).

### Performance

<a href="images/settings-performance.jpg"><img src="images/settings-performance.jpg" width="640" alt="Settings > Hardware > Performance"></a>

| Row | What it does |
|---|---|
| Little core (A510) · menu, Big cores (A715/A710) · menu, Prime core (X3) · menu | Clock cap per core type while you're in Asgard Home only. Games start at full speed. |
| GPU (Adreno 740) · menu | GPU clock cap while you're in Asgard Home only. |
| Fan | Quiet, Smart, Sport, or a fixed 30, 50, 75 or 100 %. |
| Gyro | Motion sensors while in the menu. Games set their own. Uses more battery. See [Gyro](Gyro). |
| Charge limit | 80 %, 100 % or Off. Says so when the next charge goes to 100 % once to recalibrate the gauge 🧪. |
| Bypass charging | On the cable, run from it and leave the battery alone (charges below 20 %). |
| Sleep mode | What the power button does: Sleep, Light sleep or Screen off only. |
| Wi-Fi while screens off, Bluetooth while screens off | For games set to keep running with the screens off. |
| Vulkan driver, OpenGL driver | The graphics driver for every game. A system's or game's own choice wins. |

Details: [Hardware overrides](Hardware-Overrides), [Battery life](Battery-Life), [Sleep and screens off](Sleep-and-Screens-Off).

### Network

<a href="images/settings-network.jpg"><img src="images/settings-network.jpg" width="640" alt="Settings > Hardware > Network"></a>

| Row | What it does |
|---|---|
| Wi-Fi | On/off, scan, join with the on-screen keyboard, disconnect. |
| Bluetooth | On/off, Pair a new device, and each paired device: connect, forget, battery and audio codec. See [Bluetooth](Bluetooth). |
| USB connection | Off, Network or File transfer, to a PC over USB-C. |
| IP address | The Thor's current address. |
| SSH, Samba, Syncthing | Turn each service on or off. |
| Tailscale, ZeroTier, WireGuard 🧪 | VPNs: sign in, join a network, or turn on a tunnel from a `.conf` file. |

Details: [Network and remote access](Network-and-Remote-Access).

### Storage 🧪

<a href="images/settings-storage.jpg"><img src="images/settings-storage.jpg" width="640" alt="Settings > Hardware > Storage"></a>

Free, total and used space inside and on the SD card, where the games folder is, and the system partition. See
[Storage and files](Storage-and-Files).

### Battery

<a href="images/settings-battery.jpg"><img src="images/settings-battery.jpg" width="640" alt="Settings > Hardware > Battery"></a>

What used the battery since it was unplugged: the current draw, time left at this rate, the charging session, and each
game, app, Home and sleep with its time and share. See [Battery life](Battery-Life).

### Calibration

<a href="images/settings-calibration.jpg"><img src="images/settings-calibration.jpg" width="640" alt="Settings > Hardware > Calibration"></a>

| Row | What it does |
|---|---|
| Touch screen (top), Touch screen (bottom) | Tap 5 targets, then test. |
| Reset touch calibration | Both screens back to the default. |
| Left stick, Right stick 🧪 | Centre, range and deadzone, measured step by step. |
| Left trigger, Right trigger 🧪 | Rest and full press. |
| Test controls 🧪 | Sticks and triggers as games see them. |
| Reset sticks and triggers | The driver's own range, no deadzone. |

Details: [Calibration](Calibration).

## About 🧪

<a href="images/settings-about.jpg"><img src="images/settings-about.jpg" width="640" alt="Settings > About"></a>

<a href="images/settings-emulator-versions.jpg"><img src="images/settings-emulator-versions.jpg" width="640" alt="About > Emulators: every emulator and its version"></a>

| Row | What it does |
|---|---|
| Asgard OS | Version, build and build date. |
| Linux | The kernel's version. |
| Device | AYN Thor. |
| Library | How many systems are in the library. |
| Emulators | Each shipped emulator and its version. |
| Install update / Updates | Installs an update copied to `/storage/.update` (the Thor restarts), or says how to add one. See [Install](Install). |
| Debug | Sleep audit, Controller wake fix, Controller wake fix log and Sleep experiment, for tracking down battery drain in sleep. See [Troubleshooting and logs](Troubleshooting-and-Logs). |

## Power

<a href="images/settings-power.jpg"><img src="images/settings-power.jpg" width="640" alt="Settings > Power"></a>

| Row | What it does |
|---|---|
| Sleep | Suspends now. |
| Restart | Restarts the Thor, after you confirm. |
| Power off | Shuts the Thor down, after you confirm. |

## A game's own settings

Each game has its own page too, with its emulator, core, cheats, options and hardware overrides. It isn't a category in
the sidebar: open it with **Start (+)** on a game in a game list, or **Select (−)** > Game settings. See
[Emulator and game settings](Emulator-and-Game-Settings) and [Hardware overrides](Hardware-Overrides).

## Good to know

- Settings saves each change as you make it. There's no Save button.
- A change takes effect at once where it can. Rows that need a restart say so (Device name, for example).
- English is the only language.
- Settings are kept in `/storage/.config/system/configs/system.cfg` and survive updates. Some can also be set before the
  first boot with [asgard.yml](Asgard-yml); a change you make on the Thor always wins over the yml.
