# asgard.yml: your personal config

`asgard.yml` is a small text file with your own settings: Wi-Fi, passwords, SSH keys, your RetroAchievements account,
the charge limit and so on. Nothing personal is built into the Asgard image, so a fresh card always starts from the
same defaults. Write `asgard.yml` once on your PC, put it on each new card, and the Thor comes up already set up, with
no typing on the on-screen keyboard. It's optional: most of it can also be set on the Thor itself.

> **It holds your passwords in plain text.** Don't share it, don't post it when you ask for help, and don't share an
> image you've put it on. Anyone with the card can read it.

## How to make one

1. Download [`asgard.yml.example`](https://github.com/AsgardOperationSystem/asgardos/blob/main/asgard.yml.example)
   and save it as `asgard.yml`.
2. Fill in what you want and delete the rest. A key you leave out keeps the image's default.
3. Put it on the card (next section).

A short example:

```yaml
wifi:
  enabled: 1
  ssid: MyNetwork
  key: "my wifi password"

system:
  hostname: thor
  timezone: Europe/London

root:
  password: "something better than asgardos"

ssh:
  enabled: 1
  authorized_keys:
  - ssh-ed25519 AAAA... me@my-pc
```

## Where it goes

Asgard looks in two places, at every boot, and uses the first file it finds. The two are never merged.

| Order | Path on the Thor | What that is |
|---|---|---|
| 1 | `/flash/asgard.yml` | The boot partition: the card's FAT partition (`ASGARDSD`), which any PC can open |
| 2 | `/storage/.config/asgard/asgard.yml` | Your storage: the Samba share `config`, folder `asgard` |

Three ways to get it there:

- **Copy it to the card from your PC** after you write the image: the card's FAT partition, as `asgard.yml`.
- **Put it on the image before you write it**, on a Linux PC, with
  [`inject-config.sh`](https://github.com/AsgardOperationSystem/asgardos/blob/main/inject-config.sh):

  ```
  ./inject-config.sh AsgardOS-SM8550.aarch64-<date>.img.gz asgard.yml
  ```

  It writes `AsgardOS-SM8550.aarch64-<date>-configured.img` next to the image (it needs `sfdisk`, `mcopy` from
  mtools, and `python3`). Write that file to the card instead of the `.img.gz`. It holds your passwords: don't share
  it.
- **On a running Thor**, put it in `/storage/.config/asgard/` through the Samba `config` share, SSH or the Files tool.
  It applies on the next boot.

`installtointernal` copies the card's boot partition to internal storage, so an `asgard.yml` on the card comes along
to an internal install.

## Which value wins

At every boot, each key in the file is applied unless you changed that setting on the Thor:

**image defaults < asgard.yml < your own changes on the Thor**

| Situation | Result |
|---|---|
| The setting still has the image's default | The file's value is applied |
| The setting has the value the file applied last time, and you changed the file | The new value is applied |
| You changed the setting on the Thor (Settings, `setrootpass`, ...) | Your change stays; the file never overwrites it |
| You set it back to the image's default on the Thor | The file's value applies again on the next boot |

So the file is safe to leave in place: it fills in what you haven't set, and never undoes what you did on the Thor.

## Supported keys

The keys are the Thor's own setting names (the ones in `system.cfg`), written as YAML: `wifi:` with `ssid:` under it
is the setting `wifi.ssid`. These are the ones in the example file:

| Key | Values | What it does |
|---|---|---|
| `wifi.enabled` | `1` or `0` | Wi-Fi on or off |
| `wifi.ssid`, `wifi.key` | text | The network to join and its password |
| `system.hostname` | text | The Thor's name on the network (Settings > General > Device name) |
| `system.timezone` | a zone such as `Europe/London` | Time zone |
| `"global.retroachievements"` | `1` or `0` | RetroAchievements on or off (written dotted and quoted, see below) |
| `global.retroachievements.username`, `.password` | text | Your RetroAchievements login, for unlocking in games |
| `global.retroachievements.webapikey` | text | Your web API key (retroachievements.org > Settings > Keys), for the trophy lists |
| `screenscraper.devid`, `.devpassword` | text | A ScreenScraper developer ID and password. Without them, scraping uses libretro's thumbnails only. Request them on ScreenScraper's forum |
| `screenscraper.username`, `.password` | text | Your ScreenScraper account: optional, raises the daily quota |
| `root.password` | text | The root password: root login, Samba and the Syncthing web page |
| `ssh.enabled` | `1` or `0` | SSH on or off |
| `ssh.authorized_keys` | a list | SSH public keys, added to the Thor's `authorized_keys` |
| `asgard.charge_limit` | a percentage, `full` or `100` | Battery charge limit. `full` holds at 100 %, `100` turns the limit off |
| `asgard.cpu_cap.little`, `.mid`, `.prime` | `25` to `100`, or `off` | Clock cap per core type while you're in Asgard Home. Games start at stock |
| `asgard.gpu_cap` | `25` to `100` | The GPU's clock cap while you're in Asgard Home |
| `asgard.stick_calibration` | see below | Your Thor's stick calibration on a fresh install |

The ScreenScraper keys can only be set here; Settings > General > Profile shows whether they're set.

Other settings work the same way, as long as you use their exact names: for example `samba.enabled: 1` or
`syncthing.enabled: 1` under a `samba:` or `syncthing:` heading. A wrong name is written but nothing reads it.

### Keys that have a value and children

`global.retroachievements` is both a setting (on or off) and the parent of `username`, `password` and so on. YAML can't
give a heading a value, so write that one on a line of its own, dotted and quoted:

```yaml
"global.retroachievements": 1
global:
  retroachievements:
    username: me
    password: "ra password"
```

### SSH keys

Each line of `ssh.authorized_keys` is added to `/storage/.ssh/authorized_keys` if it isn't there yet. Keys already in
that file are kept, and removing a key from `asgard.yml` doesn't remove it from the Thor.

### Stick calibration

`asgard.stick_calibration` carries a Thor's stick calibration to a fresh install, so the sticks are right from the
first boot. It's new and not yet confirmed on a Thor.

Each line is a stick driver setting and a whole number. On a Thor you've already calibrated, they're in
`/storage/.config/asgard/gpcal.sh`: a line `echo -1350 > /sys/module/rsinput/parameters/axis_leftx_min` becomes
`axis_leftx_min: -1350`.

```yaml
asgard:
  stick_calibration:
    axis_leftx_min: -1350
    axis_leftx_max: 1390
    axis_leftx_center: 12
```

A calibration you make on the Thor (Settings > Hardware > [Calibration](Calibration)) always wins. The file's values
are only used while the Thor has no calibration of its own.

## Writing the file

- Indent with spaces, never tabs.
- Put a value in quotes if it contains ` #` (a space and a hash) or starts with a quote. Anything after ` #` is a
  comment otherwise. Quoting passwords is always safe.
- Use the block form shown above. The one-line form `wifi: {ssid: x}` isn't supported yet.
- If a line can't be read, Asgard skips the whole file on that boot and applies nothing from it.

## Good to know

- `/flash/asgard.yml` wins over the copy in `/storage/.config/asgard/`. If you edit one and nothing changes, check
  whether the other exists.
- Changing the root password on the Thor with `setrootpass` makes it yours: a `root.password` in the file no longer
  touches it.
- Asgard never writes your values to its logs.
