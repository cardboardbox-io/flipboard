// swift-tools-version:5.9
// Lets the app's platform-independent core be unit tested with `swift test`
// on a Mac, without a simulator. The app target compiles the same files.
import PackageDescription

let package = Package(
    name: "FlipOffCore",
    platforms: [.macOS(.v13), .tvOS(.v17)],
    products: [.library(name: "FlipOffCore", targets: ["FlipOffCore"])],
    targets: [
        .target(name: "FlipOffCore", path: "FlipOffTV/Core", exclude: ["README.md"]),
        .testTarget(name: "FlipOffCoreTests", dependencies: ["FlipOffCore"], path: "Tests/FlipOffCoreTests"),
    ]
)
