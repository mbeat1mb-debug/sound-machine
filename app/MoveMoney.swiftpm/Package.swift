// swift-tools-version: 5.9
// Opens directly in Xcode on a Mac (double-click this folder). No project file needed.
import PackageDescription
import AppleProductTypes

let package = Package(
    name: "MoveMoney",
    platforms: [.iOS("17.0")],
    products: [
        .iOSApplication(
            name: "MoveMoney",
            targets: ["App"],
            bundleIdentifier: "com.example.movemoney",
            teamIdentifier: "",
            displayVersion: "0.1",
            bundleVersion: "1",
            appIcon: .placeholder(icon: .moon),
            accentColor: .presetColor(.blue),
            supportedDeviceFamilies: [.phone],
            supportedInterfaceOrientations: [.portrait]
        )
    ],
    dependencies: [
        .package(path: "../MoveCore")
    ],
    targets: [
        .executableTarget(
            name: "App",
            dependencies: [.product(name: "MoveCore", package: "MoveCore")],
            path: "Sources/App"
        )
    ]
)
