# RetroAchievements

[RetroAchievements](https://retroachievements.org) adds achievements to retro games. On Asgard OS you sign in once, and supported emulators unlock achievements as you play. Home's **Trophies** tab shows your progress for every game in your library that has achievements. This page covers signing in, the Trophies tab, the achievement settings and which emulators take part.

![Trophies tab](https://raw.githubusercontent.com/AsgardOperationSystem/asgardos/main/docs/screenshots/trophies.jpg)

## What you need

You need a free account on retroachievements.org. Asgard uses two things from it:

| What | Used for | Where to find it |
|---|---|---|
| Username and password | Unlocking achievements in games | Your account |
| Web API key | The Trophies tab (your progress and the achievement lists) | retroachievements.org → Settings → Keys |

Without the web API key, games still unlock achievements, but the Trophies tab stays empty.

## How to sign in on the Thor

<a href="images/ra-sign-in.jpg"><img src="images/ra-sign-in.jpg" width="640" alt="Typing your RetroAchievements username"></a>

1. Open **Settings → Achievements**.
2. Pick **Account**. Type your RetroAchievements username with the on-screen keyboard, then your password. This also switches **RetroAchievements** on.
3. Pick **Web API key** and type (or paste) your key. The row says **Set** once it's there.

To change only the username later, pick **Account** again and leave the password empty: the saved password is kept.

**Settings → General → Profile → RetroAchievements** opens the same sign-in.

## How to sign in from a PC (asgard.yml)

You can put your account in [asgard.yml](Asgard-yml) before the first boot, so a fresh install is signed in straight away:

```yaml
"global.retroachievements": 1   # written dotted and quoted, because it also has children
global:
  retroachievements:
    username: <your username>
    password: "<your password>"
    webapikey: "<your web API key>"
```

A value you change on the Thor later always wins over the file.

## The Trophies tab

<a href="images/thor-trophies.jpg"><img src="images/thor-trophies.jpg" width="720" alt="The Trophies tab"></a>

Press **RB** twice in Home (or tap the trophy icon in the dock) to open **Trophies**.

- Each tile is a game from your library that has achievements, with how many you've earned (for example `12/40`).
- The card shows the game's title, `earned / total achievements · points`, and a progress bar.
- Press **A** on a game to open its achievements. Each one shows its title, description, points, and **Unlocked** with the date (and **Hardcore** if earned in hardcore), or **Locked**.
- **B** goes back.

Asgard identifies your games the way RetroAchievements does (by hashing the game files), so it finds them whatever they're named. Results are cached, so the tab still shows your last known progress offline.

If the tab is empty, it says why:

| Message | What to do |
|---|---|
| Add your RetroAchievements username and web API key in Settings > Achievements | Sign in and add the key (above). |
| RetroAchievements refused the web API key | Check the key on retroachievements.org and enter it again. |
| Can't reach RetroAchievements | Connect to Wi-Fi. |
| No games with RetroAchievements found | None of your games has an achievement set, or none was recognised. |

## Achievement settings

<a href="images/settings-achievements.jpg"><img src="images/settings-achievements.jpg" width="640" alt="Settings > Achievements"></a>

All in **Settings → Achievements**. Each is on or off.

| Row | What it does |
|---|---|
| RetroAchievements | Achievements in supported emulators. Signing in turns it on. |
| Hardcore mode | No save states, rewind or cheats; unlocks count as hardcore. |
| Leaderboards | Submit scores. |
| Rich presence | Show what you're doing on your profile. |
| Encore mode | Unlock achievements again. |
| Challenge indicators | An icon while a challenge is active. |
| Screenshot on unlock | Save a screenshot with each unlock. |
| Unofficial achievements | Include sets still in testing. |

Settings apply when a game starts, so change them before launching.

## Which emulators support it

RetroAchievements needs support in the emulator. Asgard passes your sign-in and settings to:

- **RetroArch**, for the consoles RetroAchievements covers,
- the standalone emulators **melonDS**, **PPSSPP**, **Dolphin**, **ARMSX2**, **AetherSX2**, **Flycast**, **SkyEmu**, **DSperate** and **gopher64**.

Unlocking in each of these emulators is 🧪.

**Azahar** (3DS) and **Eden** (Switch) don't take part.

## Hardcore mode

Hardcore mode is RetroAchievements' stricter mode: unlocks count for more, but you can't use save states, rewind or cheats. That means:

- The [in-game menu](In-Game-Menu)'s **Quick load** won't load a state.
- [Cheats](Cheats) you switched on won't apply.

Turn hardcore off in **Settings → Achievements → Hardcore mode** if you want those back.

## Good to know

- Your password and key are kept in the Thor's settings. The Account row shows only your username.
- **Challenge indicators** and **Unofficial achievements** may not reach every emulator yet.
- The Trophies tab lists games from the consoles RetroAchievements knows (NES to PS2, Dreamcast, Saturn, arcade and more) that are in your library.
- Achievements earned on another device show up in the Trophies tab too, since it reads your progress from RetroAchievements.
