# Aurral for iOS (scaffold)

> **Unofficial client.** Not the official Aurral app; not affiliated with the
> upstream project. "The fork" means the server build at
> https://github.com/HylosGod/aurral.

A minimal native iOS shell for an Aurral server, mirroring the Android app:
connect to a server by address, then show the server's own UI in a chromeless
`WKWebView`.

**Status: scaffold.** It builds and connects; it does not yet have the Android
app's extras. This is intentional - finish it on a Mac.

## What works

- One address field (tailnet IP, MagicDNS name, LAN IP or domain), with the
  same normalization as Android (`http` + port 3001 for private addresses).
- Health check against `/api/health/bootstrap` before connecting.
- Full-screen `WKWebView` with inline media playback, background audio
  (`UIBackgroundModes: audio`) and the server's own sign-in page.
- The address is stored in `UserDefaults`.

## What is still to do (needs a Mac)

- **Embedded tailnet**: on iOS a VPN needs a Network Extension with special
  entitlements from Apple, so tsnet-in-app is not a drop-in like on Android.
  Simplest path today: the Tailscale app from the App Store. A `NETunnelProvider`
  wrapper around the same Go tailnet code is the longer-term route.
- **ShazamKit**: available natively on iOS (`import ShazamKit`) - an
  identify button can be added without a WebView.
- Media controls on the lock screen (MPNowPlayingInfoCenter + MPRemoteCommandCenter,
  including the native like command) driven by the same
  `window.__aurralNativePlayer` bridge the web player exposes.
- Auth-key request flow parity with the Android app.

## Build

Requires macOS with Xcode 15+ and [XcodeGen](https://github.com/yonaskolb/XcodeGen)
(`brew install xcodegen`).

```sh
cd ios
xcodegen generate
open Aurral.xcodeproj
# select your team under Signing & Capabilities, pick a device or simulator, Run
```

The bundle id `org.aurral.app` can be changed in `project.yml` if it clashes
with your signing.

## Server side

Any Aurral server works (stock or fork); the fork adds account requests and
the tailnet automation. See the Android `TAILNET.md` /
`GETTING-STARTED.md` for the server setup - it applies here too.
