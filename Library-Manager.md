# Library Manager

Add, rename and delete games on the Thor from a browser on your computer or phone, and get their art and details,
without a cable, Samba or knowing which folder each console uses. You open a page, pair it once with a code the Thor
shows, and drop your games in.

> **New, 🧪:** host-tested, not yet checked on a Thor. Report anything odd on the
> [issues page](https://github.com/AsgardOperationSystem/asgardos/issues).

## What you need

- The Thor and your computer or phone on the **same network** (the same Wi-Fi or router).
- The Thor in **Asgard Home** when you pair, not in a game: the code shows on its bottom screen.
- Any recent browser: Firefox, Chrome, Edge or Safari.

## How to open it

There are three ways to open the same page. Pick whichever suits your browser.

| Way | Address | Works in |
|---|---|---|
| **The website** | [asgardoperationsystem.github.io/asgard-library-manager](https://asgardoperationsystem.github.io/asgard-library-manager/) | Chrome and Edge (version 142 or later) |
| **The Thor's own copy** | `http://<the Thor's address>:8467` | Every browser |
| **A downloaded copy** | [`index.html`](https://github.com/AsgardOperationSystem/asgard-library-manager/blob/main/index.html), saved and double-clicked | Every browser |

The Thor's address is on the Thor: **Settings → Hardware → Network → Library Manager**, the **Address** row, something
like `http://192.168.1.30:8467`.

<a href="images/library-manager-connect.png"><img src="images/library-manager-connect.png" width="640" alt="The Library Manager asking for the Thor's address"></a>

On the website or a downloaded copy, type the number from the Address row (`192.168.1.30`; the `:8467` is added for
you) and press **Connect**.

- **Chrome and Edge** ask once whether the site may "look for and connect to devices on your local network". Choose
  **Allow**. If you blocked it by mistake, allow it again from the icon at the left of the address bar.
- **Firefox and Safari** don't let a website reach devices on your network. The page says so and shows a button,
  **Open http://…:8467/**, that opens the Thor's own copy instead. Bookmark that one.

## How to pair a browser

The first time a browser connects, the Thor asks you to prove it's yours.

1. Press **Connect**. The Thor's bottom screen shows **Code 123 456** (six digits) and the browser's address.
2. Type the six digits in the browser and press **Pair**.

<a href="images/library-manager-pair.png"><img src="images/library-manager-pair.png" width="640" alt="Typing the code the Thor shows"></a>

- You get **three tries**. After the third wrong code the Thor shows a **new** code, and you wait a little before you
  can try it: 10 seconds the first time, then 20, 40 and so on, up to 15 minutes. This keeps anyone else on your network
  from guessing.
- On the Thor, **Refuse** (or B) stops the pairing, if it isn't you. **OK** only closes the message: the code still works.
- If the browser says "go to Asgard Home on its screen", a game is in front: go back to Home (or **Back to Home**
  from the in-game menu), then press **Connect** again.

Once paired, that browser stays paired: next time it goes straight to your games.

## Browse your games

<a href="images/library-manager-console.png"><img src="images/library-manager-console.png" width="640" alt="A console's games with their covers and details"></a>

- On the left, **Your consoles** lists each console that has games, with how many. Tick **Show consoles with no
  games** to see every console, for example to upload the first game to one.
- Pick a console to see its games: the name, cover, year, developer and description that scraping found, the file
  name and its size.
- **Search** finds a game by name, file name, developer or genre. Sort by name, size or newest. **Missing art only**
  shows the games without a cover.

## Upload games

<a href="images/library-manager-upload.png"><img src="images/library-manager-upload.png" width="640" alt="Uploading: each file goes to its console"></a>

There are two ways:

- **To a console:** open it, then drop files on the page, or use **Upload games** or **Upload a folder**.
- **Anywhere:** pick **Upload anything** at the top of the list and drop your files there. Each goes to its console by
  its file type (`.gba` to Game Boy Advance, `.nds` to Nintendo DS…).

When several consoles take the same file type (`.zip`, `.chd`, `.iso`, `.bin`…), the Thor looks the game up in its
game database by its checksum. A recognised game shows its name in brackets, for example
`smw.zip (Super Mario World (USA))`. If it isn't recognised, the upload waits with a **Pick a console…** list.

Good to know:

- **Scrape art and details after each upload** (on the Upload anything page, on by default) queues each new game for
  scraping on the Thor. Its cover appears in the page, and in Home, when that's done.
- **A folder** keeps its name: drop or pick a folder for a game made of several files (a multi-disc game with its
  `.m3u`, a `.cue` with its `.bin` files, a Switch game with its updates). Home finds games one folder deep.
- **Big games are fine.** Files go in 8 MB pieces. If the connection drops, the upload carries on by itself; if you
  close the page, add the same file again later and it carries on from where it stopped.
- **The Thor stays awake** while a game is arriving, even with its lid closed, and sleeps once it's done (see
  [Sleep and screens off](Sleep-and-Screens-Off#downloads-and-scrapes-finish-first)).
- A game with the same name already on the Thor isn't overwritten: the upload stops with **Already on the Thor** and a
  **Replace** button.
- There must be room for the game plus 256 MB on the Thor. The page shows the free space at the top.
- **Cancel** stops an upload and deletes the part that arrived.

## Rename, delete and scrape

Each game has three buttons:

| Button | What it does |
|---|---|
| **Scrape** / **Scrape again** | Queues the game for scraping on the Thor (cover, screenshot, details) |
| **Rename** | Changes the file name. Its art and details stay with the old name until you scrape it again |
| **Delete** | Deletes the game file from the Thor, after asking. **Saves aren't deleted.** |

**Scrape missing art** scrapes every game on that console without a cover. The pill at the top right follows the
Thor's queue: `Scraping 3 of 40: Zelda`, or `Paused: the Thor has no internet`. Scraping uses the same sources as on
the Thor: see [Library and games](Library-and-Games#how-to-get-art-and-details).

## Unpair, turn it off

- **Unpair** (top right in the page) forgets this browser. It'll need a new code.
- On the Thor, **Settings → Hardware → Network → Library Manager → Forget paired browsers** forgets every browser.
- The **Library Manager** switch on the same page turns the service off. It's on by default, but nothing can be changed
  without pairing.

## Troubleshooting

| What you see | What to do |
|---|---|
| **Can't reach the Thor** | Check that the Thor is awake and on the same network, and the address on **Settings → Hardware → Network**. Some guest networks keep devices from seeing each other. |
| **The Thor can't show the code** | A game is in front. Go to Asgard Home, then press **Connect** again. |
| **Another browser is pairing with this Thor right now** | Finish or cancel the other one, or wait two minutes for its code to run out. |
| **Too many wrong codes: wait a moment** | Wait the time it says, then press **Connect** again. |
| A game uploaded but doesn't show in Home | Its file type isn't one that console takes (the page asks before uploading it). See [Library and games](Library-and-Games#folder-names). |
| **Can't reach the Thor** on the website, in Chrome or Edge | Allow local network access (the icon at the left of the address bar), and check the browser is version 142 or later. Or use the Thor's own copy. |
| The website offers **Open http://…:8467/** | Your browser (Firefox, Safari) doesn't let a website reach the Thor. Press it: the Thor's own copy works the same. |

## For the curious

The service is `asgard-library.py`, on port 8467. The web app is its own repository,
[asgard-library-manager](https://github.com/AsgardOperationSystem/asgard-library-manager), with the API described in
its README. The rules it follows are LIB-1 to LIB-5 in
[SPEC.md](https://github.com/AsgardOperationSystem/asgardos/blob/main/SPEC.md), and its status is in
[features](https://github.com/AsgardOperationSystem/asgardos/blob/main/docs/features.md).
