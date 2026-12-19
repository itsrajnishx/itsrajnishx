// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "PortfolioDemos",
    platforms: [.iOS(.v17), .macOS(.v14)],
    products: [
        .library(name: "PortfolioDemos", targets: ["PortfolioDemos"])
    ],
    targets: [
        .target(name: "PortfolioDemos"),
        .testTarget(name: "PortfolioDemosTests", dependencies: ["PortfolioDemos"])
    ]
)
