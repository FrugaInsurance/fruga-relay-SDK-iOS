# Changelog

## 0.2.0

- visionOS is no longer supported. The SDK supports iOS 18, iPadOS 18 and
  macOS 15. An app that builds for visionOS must stay on 0.1.0.
- New option `FrugaRelayOptions.startOnOpenBanking` (default `false`). When it
  is `true` and open banking is enabled for your account, Relay opens on the
  bank-connection screen while the user has no connected bank, and keeps the
  user's last screen otherwise. An embedded `FrugaRelayView` or
  `FrugaRelayViewController` counts a switch away and back as an open.
- A Plaid Link connection that fails now shows an error message in Relay
  instead of looking like a cancel. A plain cancel stays silent.
- New `PROCESS_TERMINATED` error messages: "WebView process terminated;
  reloading Relay" (recoverable) and "WebView process keeps terminating; Relay
  closed" (not recoverable). The error code, the `recoverable` flag and the
  behaviour are unchanged.
- Source-compatible, not binary-compatible: recompile your app against 0.2.0.

## 0.1.0

First release.

- Fruga Relay for iOS, iPadOS, macOS and visionOS.
- SwiftUI: `.frugaRelay(_:isPresented:onError:)` and `FrugaRelayView`.
- UIKit: `present(from:onError:)` and `FrugaRelayViewController`.
- Plaid Link on iOS and iPadOS, through LinkKit 7.2.3.
