# Home Screen

Asgard Home is the frontend Asgard OS boots into. Your library is shown across both screens: a grid of tiles on one screen, and a large detail card for the selected tile on the other. You start games, open Settings and reach your trophies from here. This page covers the tabs, every button, touch, reordering tiles and swapping the screens.

| Top screen | Bottom screen |
|---|---|
| ![Consoles on the top screen](https://raw.githubusercontent.com/AsgardOperationSystem/asgardos/main/docs/screenshots/home-top.jpg) | ![Console card on the bottom screen](https://raw.githubusercontent.com/AsgardOperationSystem/asgardos/main/docs/screenshots/home-bottom.jpg) |
| ![Games in a console](https://raw.githubusercontent.com/AsgardOperationSystem/asgardos/main/docs/screenshots/games-top.jpg) | ![Game card](https://raw.githubusercontent.com/AsgardOperationSystem/asgardos/main/docs/screenshots/game-bottom.jpg) |

## What's on each screen

<a href="images/home-consoles.jpg"><img src="images/home-consoles.jpg" width="560" alt="Home: consoles on the top screen, the console card on the bottom screen"></a>

<a href="images/home-games.jpg"><img src="images/home-games.jpg" width="560" alt="Inside a console: its games on top, the game card below"></a>

By default:

- **Top screen (the grid):** the tab bar (dock) at the top left, the Settings (gear) and power buttons at the top right, and the tile grid below. Settings opens on this screen too.
- **Bottom screen (the card):** your device name, the time, date and battery, a large card with the selected tile's art, and the hint bar at the bottom showing what each button does right now.

Press **L+R** to swap them. See [Swap the screens](#swap-the-screens).

## The tabs

The dock has three tabs. Press **LB** or **RB** to move between them, or tap one.

| Tab | What it shows |
|---|---|
| Home | A **Return to game** tile first, if a game is waiting in the background, then your consoles. |
| Games | Your consoles. |
| Trophies | Your games that have RetroAchievements, with how many you've earned. See [RetroAchievements](RetroAchievements). |

Only consoles that have games are listed. The Tools console holds Asgard Music, Files, Terminal, Firefox and Moonlight, and the PC console holds Steam and other PC apps. See [Library and Games](Library-and-Games).

## Buttons

The hint bar shows these at the bottom of the card screen. The Thor uses Nintendo's layout: **A** is the right face button, **B** the bottom one.

| Button | Hint | What it does |
|---|---|---|
| A | Open / Play | Opens a console or a trophy game. On a game, starts it. On the Return to game tile, goes back to the game. |
| B | Back | Goes back one level. Also closes the details view. |
| X | Screens off | Turns both screens off. Any button turns them back on and does nothing else. |
| − (Select) | Details | On a game: opens the game's actions menu (see below). Anywhere else: shows or hides details on the card. |
| Y | Reorder | Picks up the selected tile so you can move it. Shown only where tiles can be reordered. |
| L+R | Swap | Swaps the two screens. |
| + (Start) | Settings / Game settings | In a game list: opens that game's settings page. Anywhere else (the Return to game tile included): opens Settings. |
| LB / RB | | Previous / next tab. |
| D-pad | | Moves the selection. |

You can also tap the **Y Reorder**, **LR Swap** and **+ Settings** hints on the screen.

## How to start a game

1. Pick a console and press **A**.
2. Pick a game and press **A**.

If another game is waiting in the background, Asgard asks first: **Close *game*?** Picking **Close it** quits the waiting game, and anything you haven't saved in it is lost. Then the new game starts. If you pick the game that's already waiting, you go straight back to it.

## How to go back to a game you left

While playing, open the [in-game menu](In-Game-Menu) and pick **Exit → Back to Home**. The game is frozen and hidden, not closed. On the Home tab a wide **Return to game** tile appears first. Select it and press **A**.

## How to see a game's details

Press **−** on anything other than a game to switch the card between art and details. On a game, **−** opens the actions menu, which has **Details**. The details view shows:

- the game's name, console, developer, year and genre (when scraped),
- how long you've played it and when you last played, or "Not played yet",
- its description, or "No description scraped for this game."

To get descriptions and art, see [Library and Games](Library-and-Games#how-to-get-art-and-details).

## The game actions menu

<a href="images/game-menu.jpg"><img src="images/game-menu.jpg" width="640" alt="The game actions menu: Scrape this game, Cheats, Game settings, Details"></a>

Press **−** on a game. A small menu opens with:

| Item | What it does |
|---|---|
| Scrape this game | Downloads art for this game. The result shows under the menu. See [Library and Games](Library-and-Games#how-to-get-art-and-details). |
| Cheats | Opens the game's cheat list. See [Cheats](Cheats). |
| Game settings | Opens the game's settings page: emulator, core, cheats, emulator options and overrides. See [Emulator and Game Settings](Emulator-and-Game-Settings). |
| Details | Shows or hides the details view. |

Move with the d-pad, press **A** to pick, **B** to close. You can also tap an item.

## How to reorder tiles

You can reorder consoles (on the Home and Games tabs) and the games inside each console. Each console keeps its own game order.

1. Select a tile and press **Y**, or long-press it on the touchscreen. The tile lifts.
2. Move it with the d-pad, or drag it with your finger.
3. Press **A** (or **Y**) to keep the new order. Letting go of a drag, or tapping where the tile should go, also keeps it.
4. Press **B** to cancel and put everything back.

The order is saved. The Return to game tile always stays first, and tiles only trade places with tiles of the same kind.

## How to swap the screens

Press **L+R**, or tap the **LR Swap** hint. The grid and the card trade screens. Your choice is saved and kept after a restart.

The [in-game menu](In-Game-Menu) and the [Thor Panel](Thor-Panel) always open on the physical bottom screen, whichever way Home is swapped.

## The power button

The round power button at the top right of the grid screen opens a small menu:

- **Sleep**
- **Restart**
- **Power off**

Tap it to open it. Then tap an item, or use the d-pad and **A**. **B** closes it.

These act straight away, with no "are you sure?" step. If you want a confirmation, use **Settings → Power** instead, which asks before restarting or powering off.

## The Settings button

The round gear button next to the power button opens Settings by touch. **+** opens Settings too. See [Settings Overview](Settings-Overview).

> This button is new and hasn't been checked on a Thor yet.

## Using touch

The touchscreens work on both screens.

- **Tap a tile** to select it and open it (the same as pressing **A**).
- **Swipe up or down** on the grid to scroll.
- **Long-press a tile** to pick it up for reordering, then drag it.
- **Tap a tab** in the dock to switch tabs.
- **Tap the power or gear button**, or the hints in the hint bar.

If touch doesn't line up with what you see, see [Calibration](Calibration).

## Good to know

- **Recently played isn't there yet.** Asgard tracks play time per game (you can see it in the details view), but the Home tab has no Recently played row yet.
- The Home and Games tabs show the same consoles. The difference is the Return to game tile on Home.
- **X** is the quickest way to protect the OLED screens from burn-in. The screens also turn off by themselves after a while without input. See [Sleep and Screens Off](Sleep-and-Screens-Off) and [Dual Screens](Dual-Screens).
- Asgard Home is in English only.
- If a game you just copied over doesn't show, use **Settings → Library → Rescan library**.
