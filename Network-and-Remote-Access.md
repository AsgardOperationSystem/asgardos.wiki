# Network and remote access

Asgard can join Wi-Fi, talk to a PC over the USB cable, and run a few services so you can reach the Thor from
elsewhere: SSH for a shell, Samba for file shares, Syncthing to keep folders in sync, and three VPNs (Tailscale,
ZeroTier, WireGuard) to reach it away from home. Everything here is in Settings > **Hardware** > **Network**, and
everything is off on a fresh install except the [Library Manager](Library-Manager), which needs a code from the Thor's
screen before it lets a browser in. Bluetooth is on the same page: see [Bluetooth](Bluetooth).

## The Network page

<a href="images/settings-network.jpg"><img src="images/settings-network.jpg" width="640" alt="Settings > Hardware > Network"></a>

| Row | What it does |
|---|---|
| **Wi-Fi** | Turn Wi-Fi on or off, scan, join a network |
| **Bluetooth** | Pair and manage devices ([Bluetooth](Bluetooth)) |
| **USB connection** | What the USB-C port is to a PC: *Off*, *Network* or *File transfer* |
| **IP address** | The Thor's Wi-Fi address, and `USB 169.254.170.2` while USB connection is *Network* |
| **SSH** | Remote shell |
| **Samba** | Windows-style file shares on your network |
| **Syncthing** | Keeps folders in sync with your other devices |
| **Library Manager** | Manage your games from a browser ([Library Manager](Library-Manager)). On by default |
| **Tailscale**, **ZeroTier**, **WireGuard** | VPNs |

## How to connect to Wi-Fi

<a href="images/settings-wifi.jpg"><img src="images/settings-wifi.jpg" width="640" alt="Settings > Hardware > Network > Wi-Fi: networks found"></a>

<a href="images/wifi-password.jpg"><img src="images/wifi-password.jpg" width="640" alt="Typing a network's password with the on-screen keyboard"></a>

1. Settings > Hardware > Network > **Wi-Fi**.
2. Turn **Wi-Fi** on.
3. **Scan for networks**, pick yours, type its password on the on-screen keyboard.

If the password is wrong, the row says "Could not connect", and you can pick the network again. **Disconnect** leaves
the network you're on. The Thor remembers the network you joined and its password, and you can also set them in
[asgard.yml](Asgard-yml).

During a game, the in-game menu's Wi-Fi and Bluetooth tile opens the same pages 🧪.

## How to connect to a PC with a USB cable

Settings > Hardware > Network > **USB connection**, Left or Right to change it:

| Mode | What the PC sees |
|---|---|
| *Off* | Nothing (the default). The port is free for USB devices and charging |
| *Network* | A network adapter. The Thor is `169.254.170.2` and gives your PC its own address. Use it for SSH, Samba or Syncthing without Wi-Fi |
| *File transfer* | An MTP device with one folder, **Roms**: the Thor's games folder (`/storage/roms`) |

The mode is kept across restarts. Switch it back to *Off* when you want to use the port for a USB device.

## How to use SSH

1. Turn on **SSH** on the Network page.
2. From your PC: `ssh root@<thor-ip>` over Wi-Fi, or `ssh root@169.254.170.2` with USB connection set to *Network*.
3. Log in as `root` with the root password (`asgardos` until you change it).

Change the password first: see [First boot](First-Boot#how-to-change-the-root-password). To log in with a key instead,
put your public key in [asgard.yml](Asgard-yml#ssh-keys) or add it to `/storage/.ssh/authorized_keys`.

## How to use Samba (file shares)

Turn on **Samba** on the Network page, then open `\\<thor-ip>` (Windows) or `smb://<thor-ip>` (macOS, Linux) on your
PC.

| Share | Folder on the Thor | Use it for |
|---|---|---|
| `games-roms` | `/storage/roms` | Your games, one folder per system |
| `games-internal` | `/storage/games-internal` | Games kept on Asgard's own storage |
| `games-external` | `/storage/games-external` | A games card, when one is in (see [Storage and files](Storage-and-Files)) |
| `update` | `/storage/.update` | Updates: copy the `.tar` here and restart ([Install](Install#updating)) |
| `config` | `/storage/.config` | Settings and configs: `asgard.yml`, WireGuard `.conf` files, logs in `thor/` |
| `logs` | `/var/log` | System logs |
| `themes` | `/storage/.config/emulationstation/themes` | Left over from ROCKNIX; Asgard Home doesn't use it |

The shares are open to guests: anyone on the same network can read and write them while Samba is on. Turn it on at
home and off elsewhere. The `root` login with the root password works too.

## How to use Syncthing

1. Turn on **Syncthing** on the Network page.
2. On your PC, open `http://<thor-ip>:8384` and log in as `root` with the root password.
3. Add your other devices and choose the folders to share, such as your saves, in Syncthing's own web page.

## How to use a VPN 🧪

### Tailscale

1. Network > **Tailscale**, turn **Tailscale** on.
2. Choose **Sign in**. A link appears on the screen ("Waiting for you to sign in…"). Open it on your phone or PC and
   log in to your Tailscale account.
3. Once connected, the page shows the Thor's **Address**, your **Tailnet** and how many of its **Devices** are online.

The Thor joins your tailnet under its device name. **Sign out** removes it from the tailnet.

### ZeroTier

1. Network > **ZeroTier**, turn **ZeroTier** on. Its **Node ID** appears.
2. **Join a network** and type the 16-character network ID (0-9 and a-f).
3. Authorize the Node ID in ZeroTier Central. Until then the network reads "Waiting for approval in ZeroTier Central".

Joined networks are joined again at every start. Pick a network and confirm to leave it.

### WireGuard

1. Get a `.conf` file for the Thor from your WireGuard server or provider.
2. Put it in `/storage/.config/wireguard/`: the Samba share `config`, folder `wireguard`, or the Files tool. The file
   name becomes the tunnel's name, so keep it short (15 characters at most) with no spaces, such as `home.conf`.
3. Network > **WireGuard**: the tunnel is listed ("Off · not imported yet"). Select it to connect.

A tunnel you leave on comes back after a restart. Select it again to turn it off. **Forget** removes it from the Thor
but keeps its `.conf`, so you can import it again.

## How to name the Thor

<a href="images/keyboard.jpg"><img src="images/keyboard.jpg" width="640" alt="The on-screen keyboard, naming the Thor"></a>

Settings > General > **Device name**. It's the Thor's name on your network and in Tailscale, and it applies after a
restart. A fresh install is called `SM8550`. You can also set it with `system.hostname` in [asgard.yml](Asgard-yml).

## Good to know

- SSH, Samba and Syncthing all use the root password. The default, `asgardos`, is public: change it before you turn
  them on anywhere but at home.
- Each service starts or stops as soon as you flip its row.
- What happens to Wi-Fi and Bluetooth while the screens are off is set in Settings > Hardware > Performance. See
  [Sleep and screens off](Sleep-and-Screens-Off).
- If Wi-Fi drops after a sleep, the event log in `/storage/.config/thor/` records it. See
  [Troubleshooting and logs](Troubleshooting-and-Logs).
