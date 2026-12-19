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
            url: "https://github.com/shivathapaa/Nepali-Date-Picker-SPM/releases/download/3.4.0/nepali_date_picker.xcframework.zip",
            checksum: "6fe21a3cd3677dbc9658cc08f0141a0df61c85c04420d2258bdd1990d7892535"
        ),
        .binaryTarget(
            name: "nepali-date-picker-core",
            url: "https://github.com/shivathapaa/Nepali-Date-Picker-SPM/releases/download/3.4.0/nepali_date_picker_core.xcframework.zip",
            checksum: "09ab1c0275ffbe82ee0b15c527e606b1091c6f5a3f30c163ada95658f7c66604"
        )
    ]
)
