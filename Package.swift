// swift-tools-version:5.10
import PackageDescription

let package = Package(
    name: "GGAFNetworking",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "GGAFNetworking",
            targets: ["GGAFNetworking"]
        )
    ],
    dependencies: [
    ],
    targets: [
        .target(
            name: "GGAFNetworking",
            dependencies: [],
            path: "GGAFNetworking/Classes",
            resources: [
                .copy("PrivacyInfo.xcprivacy")
            ],
            publicHeadersPath: ".",
            linkerSettings: [
                .linkedFramework("UIKit", .when(platforms: [.iOS])),
                .linkedFramework("Foundation", .when(platforms: [.iOS])),
                .linkedFramework("SystemConfiguration", .when(platforms: [.iOS])),
                .linkedFramework("MobileCoreServices", .when(platforms: [.iOS])),
                .linkedFramework("CoreGraphics", .when(platforms: [.iOS])),
                .linkedFramework("UniformTypeIdentifiers", .when(platforms: [.iOS]))
            ]
        )
    ]
)
