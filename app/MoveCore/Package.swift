// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "MoveCore",
    platforms: [.iOS(.v17), .macOS(.v14)],
    products: [.library(name: "MoveCore", targets: ["MoveCore"])],
    targets: [
        .target(name: "MoveCore", resources: [.copy("ContentData")]),
        .testTarget(name: "MoveCoreTests", dependencies: ["MoveCore"]),
    ]
)
