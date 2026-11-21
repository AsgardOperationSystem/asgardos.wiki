# Updates

From Asgard 0.0.2, the Thor finds new releases by itself and installs them for you 🧪.

## A new release is out

<a href="images/ota-prompt.jpg"><img src="images/ota-prompt.jpg" width="640" alt="Asgard 0.0.2 is available: Later, Skip this version, Download"></a>

When the Thor starts, it asks GitHub for a newer release. If there is one, Home asks:

- **Download**: it downloads in the background. Keep playing.
- **Later**: asks again at the next start.
- **Skip this version**: doesn't ask about this one again.

## Install it

<a href="images/ota-ready.jpg"><img src="images/ota-ready.jpg" width="640" alt="Asgard 0.0.2 is ready: Restart now to install it?"></a>

Once it's downloaded and checked, Home asks to restart. **Restart** installs it, which takes a few minutes.
It's offered only on the charger or at **30%** battery or more.

## Settings > About > Updates

<a href="images/ota-settings.jpg"><img src="images/ota-settings.jpg" width="640" alt="Settings > About > Updates"></a>

| Row | What it does |
|---|---|
| Check for updates | Asks GitHub now |
| Download | Downloads the new release, with progress and **Cancel** |
| What's new | The release's highlights |
| Check at startup | Off: the Thor never asks GitHub by itself |
| Pre-releases | Off: only full releases are offered |

<a href="images/ota-download.jpg"><img src="images/ota-download.jpg" width="480" alt="Downloading 0.0.2, 59%, with Cancel download"></a>

## Good to know

- **Your saves, ROMs and settings stay.** The bootloader is never touched.
- **Only real releases install.** A download is installed only if it matches the release's signature. Anything else is
  deleted.
- **Wi-Fi drops or the Thor sleeps?** The download continues where it stopped.
- **Space:** it needs about twice the update's size free (about 3.5 GB).
- **Privacy:** the Thor only asks GitHub which releases exist. Nothing about you or your Thor is sent.
- **On 0.0.1, or without internet:** install by hand, as in [Install](Install#updating).
