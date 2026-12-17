// swift-tools-version:6.1
// The swift-tools-version declares the minimum version of Swift required to build this package.
//
// Used instead of Package.swift by Swift 6.3+ (Xcode 26.4+), the first Xcode that can enable package traits.
// Keep both manifests in sync: they differ only in the RxSwift trait and the language mode.

import PackageDescription

let package = Package(
    name: "HCaptcha",
    platforms: [
        .iOS(.v15),
        .visionOS(.v1)
    ],
    products: [
        // Products define the executables and libraries a package produces, and make them visible to other packages.
        .library(
            name: "HCaptcha",
            targets: ["HCaptcha"]
        ),
        .library(
            name: "HCaptcha_RxSwift",
            targets: ["HCaptcha_RxSwift"]
        ),
        .library(
            name: "HCaptcha_Journeylitics",
            targets: ["HCaptcha_Journeylitics"]
        )
    ],
    traits: [
        .trait(name: "RxSwift", description: "Enables the HCaptcha_RxSwift product and its RxSwift dependency")
    ],
    dependencies: [
        .package(url: "https://github.com/ReactiveX/RxSwift", .upToNextMajor(from: "6.10.2"))
    ],
    targets: [
        .target(
            name: "HCaptcha",
            path: "HCaptcha",
            exclude: ["Classes/Rx", "Classes/Journeylitics"],
            resources: [
                .process("Resources/PrivacyInfo.xcprivacy")
            ]
        ),
        .target(
            name: "HCaptcha_RxSwift",
            dependencies: [
                "HCaptcha",
                .product(name: "RxSwift", package: "RxSwift", condition: .when(traits: ["RxSwift"]))
            ],
            path: "HCaptcha/Classes/Rx"
        ),
        .target(
            name: "HCaptcha_Journeylitics",
            dependencies: [
                "HCaptcha"
            ],
            path: "HCaptcha/Classes/Journeylitics"
        )
    ],
    swiftLanguageModes: [.v5]
)
