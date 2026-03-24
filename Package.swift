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
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityImagePicker/2.0.0-dev-1406712/UnityImagePicker.xcframework.zip",
            checksum: "f99cfb28fefbfab9372f6a8b6fcab048badbbc70b839678c00687667e21c1e7b"
        )
    ]
)
