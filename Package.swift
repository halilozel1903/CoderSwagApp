// swift-tools-version: 6.0
// The app is built by CoderSwagApp.xcodeproj. This package runs the tests of the shop on any machine: swift test
import PackageDescription

let package = Package(
    name: "Shop",
    targets: [
        .target(name: "Shop", path: "CoderSwagApp/Shop"),
        .testTarget(name: "ShopTests", dependencies: ["Shop"]),
    ]
)
