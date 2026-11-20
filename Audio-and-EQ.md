# Audio and EQ

The Thor's speakers sound thin and harsh untuned, and headphones differ a lot from model to model. Asgard tunes the
speakers out of the box, corrects your headphones with an AutoEQ profile, and lets you adjust bass, mid and treble per
output, even from inside a game. This page covers where sound goes, volume, both EQs, the in-game Sound tile, and the
menu sounds and charger chimes.

Marks used here: **new** means built and tested on a computer, but not yet confirmed on a real Thor.

All the audio settings are in **Settings > Hardware > Audio** ("Volume and menu sounds").

## Where sound plays

| Output | When it's used |
|---|---|
| Speakers | By default |
| Headphone jack | As soon as you plug headphones in; back to the speakers when you unplug |
| Bluetooth headphones or speakers | While connected. If they drop during a game, its sound moves to the speakers. See [Bluetooth](Bluetooth). |

You don't need to pick an output: the jack takes over when something is plugged in.

## How to set the volume

- Use the volume keys. An overlay shows the level, also over games.
- Or **Settings > Hardware > Audio > Volume** ("Speaker and headphones"), in steps of 10 %.
- Or the volume slider in the [Thor Panel](Thor-Panel) (AYN button).

**One volume for every output (new).** Bluetooth headphones, the headphone jack and boot come up at the same volume the
keys step from, not at an old level saved for that output. So plugging in headphones doesn't suddenly play at a
different volume, and the first key press doesn't jump. Not yet confirmed on a Thor.

## How to choose the speaker EQ

<a href="images/settings-audio.jpg"><img src="images/settings-audio.jpg" width="640" alt="Settings > Hardware > Audio"></a>

**Settings > Hardware > Audio > Speaker EQ**, step with left and right:

| Choice | Sound |
|---|---|
| Thor tuning | Based on the Thor's Android speaker preset. |
| Joey (Retro Handhelds) | Louder, fuller bass and wider (a community JamesDSP tuning). |
| Off | The speakers as they are. |

Every EQ ends in a limiter, so no preset (with or without bass and treble on top) can clip.

## How to set up headphone EQ with AutoEQ

AutoEQ has correction profiles for thousands of headphone models (about 8,850). The headphone EQ is for wired
headphones in the jack.

1. Connect to Wi-Fi: the search needs internet.
2. Go to **Settings > Hardware > Audio > Find your headphones** ("AutoEQ corrects your model's sound; needs internet").
3. Type your headphone model on the on-screen keyboard.
4. Pick your model from the list. The source of each measurement is shown; the first ones are the most reliable.

The profile applies at once and is saved on the Thor, so it works offline afterwards.

To switch between headphones:

- **Headphone EQ** steps through **Thor tuning**, **Off** and every AutoEQ profile you've downloaded.
- Once you have a profile, **Your headphones** ("Saved AutoEQ profiles, or find another model") lists them; pick one,
  or **Find another model**.

The Headphone EQ row shows the profile in use ("AutoEQ profile: …").

## How to change bass, mid and treble

<a href="images/settings-tone.jpg"><img src="images/settings-tone.jpg" width="640" alt="Bass, mid and treble for the speaker and the headphones"></a>

**Settings > Hardware > Audio > Bass, mid and treble** ("For the speaker and the headphones, on top of their EQ"):
bass (below 100 Hz), mid (around 1 kHz) and treble (above 8 kHz), each from −6 to +6 dB, separately for the speaker and
the headphones. They add to whichever EQ that output uses.

## How to change sound during a game (new)

Press Home to open the [in-game menu](In-Game-Menu) and pick **Sound** ("EQ, bass, mid and treble"). It shows the EQ
and bass, mid and treble of the output that's playing (speaker or headphones). Changes are heard at once, with no gap
in the game's sound, and they're the same settings as in Settings, so they stay.

- Bluetooth has no EQ. With Bluetooth playing, the page shows the speaker's settings and says so.
- If a game has its own Sound EQ override, the menu shows it and leaves it alone.

**New:** built and host-tested, not yet confirmed on a Thor.

## How to set EQ per game

In a system's or game's **Emulator options > Hardware overrides > Sound EQ**, you can set the speaker EQ (Thor's own,
Joey's, Off) and the headphone EQ (Thor's own, AutoEQ profile, Off). It lasts until the game ends and leaves your saved
setting alone. See [Hardware overrides](Hardware-Overrides).

## Menu sounds and charger chimes

In **Settings > Hardware > Audio**:

- **Menu sounds** ("Clicks when moving and selecting"): on or off.
- **Menu sound volume:** Quiet, Medium or Loud.
- **Charger sounds** ("A chime when the charger is plugged in or out"): on or off.

Menu sounds start without delay: an output stays open for 60 seconds after a sound, so the next click doesn't wait
for it to reopen.

## Good to know

- If an EQ change says "Saved: heard from the next game", the running game keeps its old EQ until it ends; the next
  one gets the new one.
- AutoEQ search needs internet. Profiles you've already downloaded don't.
- The headphone EQ doesn't switch by itself when you change headphones: pick the right profile in **Headphone EQ** or
  **Your headphones**.
- Bluetooth audio has no EQ in Asgard. To trade quality for a steadier link, change the codec instead
  ([Bluetooth](Bluetooth)).
