// swift-tools-version:5.9
import PackageDescription
let package = Package(
	name: "Tashi",
	platforms: [.iOS(.v15)],
	products: [.library(name: "Tashi", targets: ["Tashi"])],
	targets: [.binaryTarget(name: "Tashi",
		url: "https://github.com/tashi-sdk/tashi-ios/releases/download/0.9.0/Tashi.xcframework.zip",
		checksum: "c6ad42b6071ef7a0cf443cc3539dcbe07c5b2b39fbcaa0efa18160b0df3331b7")]
)
