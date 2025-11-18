// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "App",
    // can have top-level dependency telling SPM to getch external package from url. can then be used in targets below.
    // platforms: [.macOS(.v12)],
    products: [
        .executable(name: "App", targets: ["App"]),
    ],
    targets: [
        .executableTarget( // add executable
            name: "App",
            dependencies: [
                .target(name: "Physics"),
                .target(name: "SDL3"),
                .target(name: "Lib")
            ],
            path: "Sources/App",
            cSettings: [ // swift forwards to Clang, affects all C/ObjC header lookups performed when building swift target.
                         // this is resolving all the headers mentioned inside SDL.h which would otherwise need their own -I paths
                .unsafeFlags(["-I", "/opt/homebrew/include"]),
            ],
            swiftSettings: [
                .interoperabilityMode(.Cxx)
            ],
            linkerSettings: [
                // .linkedLibrary("SDL3"), // dont need this if module map used, modulemap causes linker to pull SDL3 dylib
                .unsafeFlags(["-L/opt/homebrew/lib"]), // for SDL3, adds link-time library search path
                .unsafeFlags(["/Users/nishadsharma/SDLSwiftPMTest/Sources/build/liblib.dylib", "-Xlinker", "-rpath", "-Xlinker", "@loader_path/../../../Sources/build"])
                // first absolutepath gets linker to succeed at buildtime. rest is for runtime dyld linking.
                // if the library was installed to a normal location /opt/homebrew/lib or /usr/local/lib then we wouldn't need runtime dyld linking flags. 
                // for Lib - rpath = runtime search path, list of dirs embedded in mach-o binary that dyld uses at runtime to locate dylibs. needed because liblib.dylib is not in standard location that dyld would check.
                // -Xlinker for passing next option to linker
                // @loader_path starts at .build/arm64-apple-macosx/debug/App which is the main executable.
            ]
        ),
        .target( // add library
            name: "Math",
        ),
        .target( // add library with dependency
            name: "Physics", 
            dependencies: [ // in cmake could be find_package or FetchContent or adding subdirectories; link with target_link_libraries
                .target(name: "Math")
            ]
        ),
        .systemLibrary( // looks for modulemap using name
            name: "SDL3",
        ),
        .systemLibrary(
            name: "Lib",
        )
    ]
)

// cmake example of above SPM setup when pkg-config was used..

// # CMakeLists.txt
// cmake_minimum_required(VERSION 3.20)
// project(App LANGUAGES CXX) # language choice is conceptual for Swift you'd use Swift support

// add_library(Math STATIC
//     Sources/Math/*.swift
// )

// add_library(Physics STATIC
//     Sources/Physics/*.swift
// )
// target_link_libraries(Physics PRIVATE Math)

// add_executable(App
//     Sources/App/*.swift
// )
// target_link_libraries(App PRIVATE Physics)

// add_executable(App2
//     Sources/App2/*.swift
// )