// swift-tools-version:5.7
import PackageDescription

let package = Package(
    name: "UnityImagePicker",
    platforms: [.iOS(.v12)],
    products: [
        .library(
            name: "UnityImagePicker",
            targets: ["UnityImagePickerWrapper"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/onesdkspm/UnityBridge.git", from: "2.0.3"),
        .package(url: "https://github.com/onesdkspm/BTImagePicker.git", from: "2.0.3"),
        .package(url: "https://github.com/onesdkspm/BTSDKUIKitCore.git", from: "2.0.3"),
    ],
    targets: [
        // ========== Wrapper Target（统一管理系统依赖）==========
        .target(
            name: "UnityImagePickerWrapper",
            dependencies: [
                .byName(name: "UnityImagePicker"),
                .product(name: "UnityBridge", package: "UnityBridge"),
                .product(name: "BTImagePicker", package: "BTImagePicker"),
                .product(name: "BTSDKUIKitCore", package: "BTSDKUIKitCore"),
            ],
            path: "UnityImagePickerWrapper",
            linkerSettings: [
                // iOS 系统框架
                
                // 系统库
            ]
        ),
        
        // ========== Binary Frameworks ==========
        .binaryTarget(
            name: "UnityImagePicker",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityImagePicker/2.0.3-dev-1481392/UnityImagePicker.xcframework.zip",
            checksum: "f954379fbaa05521e1c9c2659fbe7e9cc1b429c04080bd2750c0d2008fde6d49"
        )
    ]
)
