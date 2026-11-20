# Bluetooth

Asgard pairs and connects Bluetooth headphones, speakers and controllers from its own Settings, with no keyboard or
SSH. For connected headphones it shows their battery and the codec they play over, and lets you switch the codec.
You can reach the same pages from inside a game. This page covers pairing, connecting, forgetting, battery and codec,
Bluetooth while the screens are off, and what to do when something doesn't connect.

Marks used here: **new** means built and tested on a computer, but not yet confirmed on a real Thor.

Bluetooth lives in **Settings > Hardware > Network > Bluetooth**.

## How to turn Bluetooth on or off

Open **Settings > Hardware > Network > Bluetooth** and switch the **Bluetooth** row. Your paired devices are listed
below it while it's on. **Airplane mode** in the [Thor Panel](Thor-Panel) also turns the radios off.

## How to pair headphones, speakers or a controller

<a href="images/settings-bluetooth.jpg"><img src="images/settings-bluetooth.jpg" width="640" alt="Settings > Hardware > Network > Bluetooth"></a>

1. Turn Bluetooth on.
2. Pick **Pair a new device** ("Controllers, headphones"). The Thor starts looking while this page is open.
3. Put your device in pairing mode.
4. Pick it from the list. Each device shows its type: **Controller** or **Audio**.
5. Wait: "This can take up to a minute". When it's done, you're back on the Bluetooth page.

Checked on a Thor with a pair of Bluetooth headphones: paired, connected, and sound heard. Pairing a controller from
this page hasn't been tried yet.

## How to connect, disconnect or forget a device

Pick the device in the Bluetooth list to open its page:

- **Connect** / **Disconnect.** This can take up to half a minute. If it fails, the row says why.
- **Forget this device.** Asks first; you'll have to pair it again.

The list shows each device as **Paired**, or **Connected** with its codec and battery when known, for example
"Connected · LDAC · battery 80%".

## Headphone and controller battery

A connected device that reports its battery shows it in the list and on its page (**Battery**).

- **Headphones** send their battery level over the hands-free profile (HFP). Asgard reads it through BlueZ, the Linux
  Bluetooth service. Checked on a Thor with one pair of headphones. Some headphones report it a few seconds after
  connecting.
- **Bluetooth LE devices** report it through BlueZ too.
- **DualSense, DualShock 4 and Switch Pro controllers** report it through their Linux drivers. Controller battery
  hasn't been tried on a Thor yet.

A device that doesn't report a battery just shows no battery row.

## The audio codec, and how to change it

Connected headphones or speakers show the codec they play over: LDAC, aptX HD, AAC, SBC, or mSBC/CVSD for calls.

On the device's page, **Audio codec** ("Sound quality, or a steadier link") steps with left and right through the
codecs the device offers, best first. The sound stops for a second or two while it switches, then comes back on the
new codec. Your choice is kept when the headphones reconnect. Checked on a Thor.

Which to pick:
- **LDAC** or **aptX HD:** best quality, if your headphones offer them and the link is clean.
- **AAC** or **SBC:** fewer dropouts if the sound cuts out, for example at a distance.

## Bluetooth from the in-game menu (new)

Press Home in a game, then **Wi-Fi and Bluetooth** ("Networks, headphones, controllers") > **Bluetooth**. It's the same
page as in Settings, drawn as the menu: pair, connect, disconnect, see battery and codec. **B** goes back to the menu.
Built and host-tested, not yet confirmed on a Thor.

## Bluetooth while the screens are off

For games that keep running with the screens off (music, for example), **Settings > Hardware > Performance >
Bluetooth while screens off** decides what happens:

- **On** (default): Bluetooth stays up, and music keeps playing in your headphones. Checked on a Thor, with no stutter.
- **Off:** Bluetooth goes off with the screens, to save battery, and comes back with them. Headphones that were
  connected reconnect with no button press. Checked on a Thor.

A system or game can set its own in Hardware overrides. See [Sleep and screens off](Sleep-and-Screens-Off).

## Troubleshooting

| Problem | Try this |
|---|---|
| The device isn't in the list | Put it in pairing mode again, and keep the Pair a new device page open while it looks. Make sure it isn't connected to a phone. |
| Pairing fails | Forget the device on the Thor (if it's listed) and on the device itself if it remembers pairings, then pair again. |
| Headphones don't reconnect after sleep or screens off | Open the device's page and pick **Connect**. If it fails, the row says why. |
| Sound cut out and moved to the speakers | The headphones dropped. Reconnect them; the game's sound follows. |
| Sound stutters or drops | Switch the **Audio codec** to AAC or SBC. |
| No battery shown | The device doesn't report it, or hasn't yet: wait a few seconds after connecting. |
| No EQ on Bluetooth | Asgard doesn't apply EQ to Bluetooth. See [Audio and EQ](Audio-and-EQ). |

If it still doesn't work, collect the event log and open an issue: see
[Troubleshooting and logs](Troubleshooting-and-Logs).

## Good to know

- After headphones drop during a game, its sound moves to the speakers (checked on a Thor).
- A game opening the microphone doesn't switch your headphones to call quality: music stays on the music codec.
- Volume is shared by every output; Bluetooth headphones come up at the current volume (**new**, see
  [Audio and EQ](Audio-and-EQ)).
