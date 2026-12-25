# Tashi for iOS

Let users import playlists from other music services into your app.

## Install

The SDK links on iOS 15+. The transfer screen requires iOS 16+. Hide the import button when `TashiTransfer.isSupported` is false.

SDK 0.9.0 adds about 7 MB to the download and 17 MB to the installed app. Measured on an empty arm64 Release app using an unsigned build and a ZIP download estimate.

**Xcode** — Add `https://github.com/tashi-sdk/tashi-ios.git` under Package Dependencies. Choose **Up to Next Minor Version** from `0.9.0` and link **Tashi**.

**Package.swift** — Add the package to your dependencies and the product to your app target.

```swift
// Package dependencies
.package(url: "https://github.com/tashi-sdk/tashi-ios.git", .upToNextMinor(from: "0.9.0"))

// Target dependencies
.product(name: "Tashi", package: "tashi-ios")
```

## Open the transfer screen

Replace the placeholder with your dashboard test key. Call `openTransfer(from:)` with the visible view controller.

```swift
import UIKit
import Tashi

private final class TransferEvents: TashiAnalyticsReceiver {
	static let shared = TransferEvents()

	func tashi(didRecord event: TashiEvent) {
		switch event.name {
		case .tracksAdded: print("Add step finished")
		case .cancelled: print("Transfer cancelled")
		case .failed: print("Transfer failed")
		default: break
		}
	}
}

@MainActor
func openTransfer(from presenter: UIViewController) {
	guard TashiTransfer.isSupported else { return }
	var config = TashiConfiguration(publishableKey: "tm_pk_test_…")
	config.tokenProvider = { "test_user_1" }
	config.analyticsReceiver = TransferEvents.shared
	TashiTransfer.present(from: presenter, configuration: config)
}
```

A test key (`tm_pk_test_…`) selects the sandbox with mock services. For production, register your bundle ID, use a live key (`tm_pk_live_…`) and return the signed-in user’s current access token for your service on each request. Keep secret keys on your server.

Include [NOTICE](NOTICE) and [third-party licenses](licenses/) in your app’s acknowledgements.

[Full docs](https://partners.transfermusic.art/docs/sdk-ios.html) · [Dashboard sign-in](https://partners.transfermusic.art/dashboard/sign-in.html) · [License](LICENSE) · [Release notes](RELEASES.md)
