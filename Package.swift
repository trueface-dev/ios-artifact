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
            url: "https://github.com/trueface-dev/ios-artifact/releases/download/v0.3.2/TrueFaceLiveness.xcframework.zip",
            checksum: "154f42ef188f1661eecbcd3cc56e003697c5847e75627d85fdd73887cf4cafc0"
        )
    ]
)
