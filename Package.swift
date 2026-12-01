// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "CloudXBigoAdapter",
    platforms: [
        .iOS(.v13),
    ],
    products: [
        .library(
            name: "CloudXBigoAdapter",
            targets: ["CloudXBigoAdapterPackage"]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/cloudx-io/cloudx-ios-swift-package-core.git",
            from: "3.9.1"
        ),
        .package(
            url: "https://github.com/bigo-ads/BigoADS-Swift-Package.git",
            exact: "6.2.0"
        ),
    ],
    targets: [
        .binaryTarget(
            name: "CloudXBigoAdapter",
            url: "https://github.com/cloudx-io/cloudx-ios-swift-package-adapter-bigo/releases/download/binary/6020000.0.0/CloudXBigoAdapter.xcframework.zip",
            checksum: "791ced34ee9fee4f8ef7c4ec5563325d4dd4305b7bb404137f3b0b5e4b9e4434"
        ),
        .target(
            name: "CloudXBigoAdapterPackage",
            dependencies: [
                "CloudXBigoAdapter",
                .product(name: "CloudXCore", package: "cloudx-ios-swift-package-core"),
                .product(name: "BigoADS", package: "bigoads-swift-package"),
            ],
            linkerSettings: [.linkedLibrary("c++")]
        ),
        .testTarget(
            name: "CloudXBigoAdapterSwiftTests",
            dependencies: ["CloudXBigoAdapterPackage"],
            linkerSettings: [.unsafeFlags(["-Xlinker", "-ObjC"])]
        ),
        .testTarget(
            name: "CloudXBigoAdapterObjCTests",
            dependencies: ["CloudXBigoAdapterPackage"],
            linkerSettings: [.unsafeFlags(["-Xlinker", "-ObjC"])]
        ),
    ]
)
