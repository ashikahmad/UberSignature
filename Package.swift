// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "UberSignature",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "UberSignature",
            targets: ["UberSignature"]
        )
    ],
    targets: [
        .target(
            name: "UberSignature",
            path: "Sources/Swift"
        )
    ]
)
