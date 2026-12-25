// swift-tools-version: 5.8
import PackageDescription

let package = Package(
    name: "TrueFaceLiveness",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "TrueFaceLiveness",
            targets: ["TrueFaceLiveness"]),
    ],
    dependencies: [],
    targets: [
        .binaryTarget(
            name: "TrueFaceLiveness",
            url: "https://github.com/trueface-dev/ios-artifact/releases/download/v0.3.5/TrueFaceLiveness.xcframework.zip",
            checksum: "ded8ed728708d31919b9f9e8615d04b533eda43033c2089dd5ca556b0ccf64e8"
        )
    ]
)
