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
            url: "https://github.com/trueface-dev/ios-artifact/releases/download/v0.3.4/TrueFaceLiveness.xcframework.zip",
            checksum: "ff7105230d2fbeca239991b16ac38bfeb898365a83bcdcf5002488dbbc8d4768"
        )
    ]
)
