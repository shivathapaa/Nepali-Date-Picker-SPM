// swift-tools-version:5.5

import PackageDescription

// Two mutually exclusive products: the UI framework embeds core, so linking both
// duplicates the Kotlin runtime and core symbols. Use "nepali-date-picker" for UI +
// conversion, or "nepali-date-picker-core" for conversion only.
//
// "nepali-date-picker-core" supports arm64 macOS; the UI product is iOS-only because
// Compose Multiplatform has no embeddable AppKit host. The macOS floor is the macosArm64
// minimum; Intel Macs are unsupported.
let package = Package(
    name: "nepali-date-picker",
    platforms: [
        .iOS(.v15),
        .macOS(.v12),
    ],
    products: [
        .library(name: "nepali-date-picker", targets: ["nepali-date-picker"]),
        .library(name: "nepali-date-picker-core", targets: ["nepali-date-picker-core"])
    ],
    targets: [
        .binaryTarget(
            name: "nepali-date-picker",
            url: "https://github.com/shivathapaa/Nepali-Date-Picker-SPM/releases/download/3.5.0/nepali_date_picker.xcframework.zip",
            checksum: "e7a07ef25b82cf979313a062c5ec02c3de9df21219e7cd2f3fb8018d6ed2fa72"
        ),
        .binaryTarget(
            name: "nepali-date-picker-core",
            url: "https://github.com/shivathapaa/Nepali-Date-Picker-SPM/releases/download/3.5.0/nepali_date_picker_core.xcframework.zip",
            checksum: "25e2dbc002be7147e025b276e1b321ea99d42d3d3c632dbadd2bdb53d2f70e2c"
        )
    ]
)
