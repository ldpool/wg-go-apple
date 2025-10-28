// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let filename = "wg-go.xcframework.zip"
let version = "0.0.20251028"
let checksum = "b7ee416ee41a8af6f59d04da2c0a3696fcf090a357ff56905a01e0d3da88649f"

let package = Package(
    name: "WGKitGo",
    platforms: [
        .iOS(.v15),
        .macOS(.v12),
        .tvOS(.v17),
    ],
    products: [
        .library(
            name: "WGKitGo",
            targets: ["WGKitGo"]
        )
    ],
    targets: [
        .binaryTarget(
            name: "WGKitGo",
            url:
                "https://github.com/ldpool/wg-go-apple/releases/download/\(version)/\(filename)",
            checksum: checksum
        )
        /*
                // local development
               .binaryTarget(
                   name: "WGKitGo",
                   path: "src/out/wg-go.xcframework"
               )
        */
    ]
)
