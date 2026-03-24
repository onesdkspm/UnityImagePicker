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
        .package(url: "https://github.com/onesdkspm/UnityBridge.git", from: "2.0.0"),
        .package(url: "https://github.com/onesdkspm/BTImagePicker.git", from: "2.0.0"),
    ],
    targets: [
        // ========== Wrapper Target（统一管理系统依赖）==========
        .target(
            name: "UnityImagePickerWrapper",
            dependencies: [
                .byName(name: "UnityImagePicker"),
                .product(name: "UnityBridge", package: "UnityBridge"),
                .product(name: "BTImagePicker", package: "BTImagePicker"),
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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityImagePicker/2.0.0/UnityImagePicker.xcframework.zip",
            checksum: "c22e29f75e560f2512b35f557d2086d3b5a0557956b5ab04fbdeca94d5472af0"
        )
    ]
)
