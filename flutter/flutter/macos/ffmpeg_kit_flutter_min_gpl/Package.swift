// swift-tools-version: 5.9

import PackageDescription

let frameworks = [
    "ffmpegkit",
    "libavdevice",
    "libavcodec",
    "libavfilter",
    "libavformat",
    "libavutil",
    "libswresample",
    "libswscale",
]

let package = Package(
    name: "ffmpeg_kit_flutter_min_gpl",
    platforms: [.macOS(.v10_15)],
    products: [
        .library(name: "ffmpeg-kit-flutter-min-gpl", targets: ["ffmpeg_kit_flutter_min_gpl"]),
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
    ],
    targets: [
        .target(
            name: "ffmpeg_kit_flutter_min_gpl",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ] + frameworks.map { .target(name: $0) }
        ),
    ] + frameworks.map { name in
        .binaryTarget(name: name, path: "Frameworks/ffmpeg-kit-macos-min-gpl/\(name).xcframework")
    }
)
