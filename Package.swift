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
        .iOS(.v14),
        .macOS(.v12),
    ],
    products: [
        .library(name: "nepali-date-picker", targets: ["nepali-date-picker"]),
        .library(name: "nepali-date-picker-core", targets: ["nepali-date-picker-core"])
    ],
    targets: [
        .binaryTarget(
            name: "nepali-date-picker",
            url: "https://github.com/shivathapaa/Nepali-Date-Picker-SPM/releases/download/3.3.0/nepali_date_picker.xcframework.zip",
            checksum: "95a259722e87ce4d2eb233b9360c3b1a8a25667b90b78ce61a6b33eca5c31d21"
        ),
        .binaryTarget(
            name: "nepali-date-picker-core",
            url: "https://github.com/shivathapaa/Nepali-Date-Picker-SPM/releases/download/3.3.0/nepali_date_picker_core.xcframework.zip",
            checksum: "57f64dac9083490e4aabf65b768b919429ffe7fb89f025a5027311bed2011ae4"
        )
    ]
)
