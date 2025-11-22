// swift-tools-version:6.2
import PackageDescription

let package = Package(
    name: "SDLSwiftPMTest",
    products: [
        .executable(name: "App", targets: ["App"]),
        .library(name: "Math", type: .dynamic, targets: ["Math"]),
    ],
    targets: [
        .executableTarget(
            name: "App",
            dependencies: ["Physics", "SDL3", "Lib"],
            path: "Sources/App",
            cSettings: [.unsafeFlags(["-I", "/opt/homebrew/include"])],
            cxxSettings: [.unsafeFlags(["-std=c++17", "-I", "Sources"])],
            swiftSettings: [
                .interoperabilityMode(.Cxx),
                // Forward the Clang include to the Swift frontend as a single token so Xcode gets the -I
                // .unsafeFlags(["-Xcc", "-I/opt/homebrew/include"]),
                .unsafeFlags(["-I/opt/homebrew/include"]),
            ],
            linkerSettings: [
                .unsafeFlags(["-L/opt/homebrew/lib"]),
                // Link local CMake-built dylib directly (absolute path). Keep rpath so runtime finds it.
                // Use an absolute rpath so Xcode-launched executables resolve the dylib from the repo build folder.
                .unsafeFlags(["/Users/nishadsharma/SDLSwiftPMTest/Sources/build/liblib.dylib", "-Xlinker", "-rpath", "-Xlinker", "/Users/nishadsharma/SDLSwiftPMTest/Sources/build"]),
            ]
        ),
        .target(
            name: "Math", 
            path: "Sources/Math",
            swiftSettings: [
                .interoperabilityMode(.Cxx),
                .unsafeFlags(["-module-name", "Math", "-emit-clang-header-path", "Sources/Math/Math-Swift.h"]),
            ]
        ),
        .target(
            name: "Physics", 
            dependencies: ["Math"], 
            path: "Sources/Physics",
            swiftSettings: [
                .interoperabilityMode(.Cxx),
            ]
            ),
        .systemLibrary(name: "SDL3", path: "Sources/SDL3"),
        .systemLibrary(name: "Lib", path: "Sources/Lib"),
    ]
)
