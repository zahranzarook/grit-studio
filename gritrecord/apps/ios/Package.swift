// swift-tools-version:5.10
// SwiftPM package over the platform-independent part of the iOS app's Shared/ folder, so it builds and is tested
// with Swift on Linux (Foundation and FoundationNetworking) and on macOS, without Xcode. The files are named by path:
// nothing moved, so project.yml (the Xcode project) keeps compiling the same Shared/ folder. Not in the package: the
// AVFoundation segment writer (Shared/SegmentWriter.swift), the app (GritRecord/) and the broadcast extension
// (GritRecordBroadcast/), which need Xcode and a device. See README.md.
import PackageDescription

let package = Package(
    name: "GritRecordShared",
    platforms: [.macOS(.v13), .iOS(.v16)],
    products: [
        .library(name: "GritRecordShared", targets: ["GritRecordShared"]),
    ],
    targets: [
        .target(
            name: "GritRecordShared",
            path: ".",
            exclude: ["Tests", "GritRecordTests", "GritRecord", "GritRecordBroadcast", "Shared/SegmentWriter.swift", "project.yml", "README.md"],
            sources: [
                "Shared/PairingLink.swift",
                "Shared/SharedSettings.swift",
                "Shared/GritRecordClient.swift",
                "Shared/ChunkUploader.swift",
                "Shared/PendingUploads.swift",
                "LinuxSupport",
            ]
        ),
        .testTarget(
            name: "GritRecordSharedTests",
            dependencies: ["GritRecordShared"],
            path: ".",
            exclude: ["Shared", "LinuxSupport", "GritRecord", "GritRecordBroadcast", "project.yml", "README.md"],
            sources: [
                "Tests/GritRecordSharedTests",
                "GritRecordTests/PairingLinkTests.swift",
            ]
        ),
    ]
)
