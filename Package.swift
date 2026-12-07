// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "APSSPMediationAdFit",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(name: "APSSPMediationAdFit", targets: ["APSSPMediationAdFit"]),
    ],
    dependencies: [
        .package(url: "https://github.com/IGAWorksDev/ap-APSSPSDK-SPM.git", from: "3.4.0"),
        .package(url: "https://github.com/adfit/adfit-spm.git", exact: "3.21.24"),
    ],
    targets: [
        .target(name: "APSSPMediationAdFit",
                dependencies: [
                    .product(name: "APSSPSDK", package: "ap-APSSPSDK-SPM"),
                    .product(name: "AdFitSDK", package: "adfit-spm"),
                ],
                path: "Sources/MediationAdFit"),
    ]
)
