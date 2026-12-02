// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "ProofHello",
    platforms: [.iOS(.v15)],
    products: [.library(name: "ProofHello", targets: ["ProofHello"])],
    targets: [
        .binaryTarget(
            name: "MobileVLCKit",
            url: "https://github.com/tylerjonesio/vlckit-spm/releases/download/3.6.0/VLCKit-all.xcframework.zip",
            checksum: "5da4747e001900bbb4153f58db2be4695096c9c2350aea00376ad67b39c053f6"
        ),
        .target(
            name: "ProofHello",
            dependencies: ["MobileVLCKit"],
            linkerSettings: [
                .linkedFramework("QuartzCore", .when(platforms: [.iOS])),
                .linkedFramework("CoreText", .when(platforms: [.iOS])),
                .linkedFramework("AVFoundation", .when(platforms: [.iOS])),
                .linkedFramework("Security", .when(platforms: [.iOS])),
                .linkedFramework("CFNetwork", .when(platforms: [.iOS])),
                .linkedFramework("AudioToolbox", .when(platforms: [.iOS])),
                .linkedFramework("OpenGLES", .when(platforms: [.iOS])),
                .linkedFramework("CoreGraphics", .when(platforms: [.iOS])),
                .linkedFramework("VideoToolbox", .when(platforms: [.iOS])),
                .linkedFramework("CoreMedia", .when(platforms: [.iOS])),
                .linkedLibrary("c++", .when(platforms: [.iOS])),
                .linkedLibrary("xml2", .when(platforms: [.iOS])),
                .linkedLibrary("z", .when(platforms: [.iOS])),
                .linkedLibrary("bz2", .when(platforms: [.iOS])),
                .linkedLibrary("iconv", .when(platforms: [.iOS]))
            ]
        )
    ]
)
