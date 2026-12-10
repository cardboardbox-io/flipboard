# FlipOff for Apple TV

A SwiftUI tvOS app that turns an Apple TV into a split-flap board, driven by
the [`flipoffd`](../server) server on your Mac. Every TV in the house shows the
same message and flips the same tiles at the same moment.

## Build and install

1. Open `FlipOff.xcodeproj` in Xcode 16 or newer.
2. Select the **FlipOff** target › *Signing & Capabilities* and pick your team.
   A free Apple ID works for your own devices.
3. Pair your Apple TV (Xcode › Window › Devices and Simulators; on the TV:
   Settings › Remotes and Devices › Remote App and Devices), select it as the
   run destination, and press ⌘R.

Requires tvOS 17 or later. If you prefer [XcodeGen](https://github.com/yonaskolb/XcodeGen),
`project.yml` regenerates an equivalent project.

## First launch

The app searches the network for FlipOff servers over Bonjour, the way the Plex
app finds Plex servers. Allow local network access when tvOS asks.

- One server found: it connects automatically.
- Several found: pick one. Your choice is remembered.
- Nothing found (for example on networks that block multicast): open the server
  list, choose *Or enter an address*, and type the Mac's IP address, e.g. `192.168.1.20:3547`.

You can also name the TV (e.g. "Kitchen") so you can tell your TVs apart in the
admin page.

## Siri Remote

| Button | Action |
|---|---|
| ◀︎ / ▶︎ (click or swipe) | Previous / next message, on **every** TV |
| Play/Pause | Pause or resume the rotation, on every TV |
| ▲ / ▼ | Sound on / off (this TV only) |
| Click (center) | Info panel: server, message *n / m*, controls, **Change Server…** |
| Back / Menu | Close the panel, or leave the app |

The screen saver is turned off while FlipOff is open. If the server goes away,
the board keeps its last message, shows a small *Reconnecting* badge, and
picks up again on its own. If the Mac gets a new IP address, the app finds it
again by its server ID.

## How it works

The app is deliberately thin. The Go server does layout, scheduling and all the
randomness, and the TV replays a scripted animation against a synchronized
clock (see [server/README.md](../server/README.md#how-sync-works)).

```
FlipOffTV/
  FlipOffApp.swift            app entry point
  Core/                       Foundation-only: wire protocol, clock sync, tile timeline
  Services/AppModel.swift     state, server choice, remote actions
  Services/ServerBrowser.swift Bonjour discovery (NWBrowser) and resolution
  Services/BoardConnection.swift WebSocket, reconnect, NTP-style clock sync
  Services/SoundPlayer.swift  the recorded flap sound, scheduled on the audio clock
  Views/                      board, tiles, info panel, server picker
  Resources/flap.mp3          recording of a real split-flap display
  Assets.xcassets             layered app icon + Top Shelf image
```

`TileView` draws each tile, and `TimelineView` only ticks while a transition is
running, so an idle board costs nothing.

The `Core` folder is also a Swift package, so the protocol and timing logic can
be tested on a Mac without a simulator:

```bash
cd apple-tv && swift test
```
