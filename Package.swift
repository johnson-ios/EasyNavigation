// swift-tools-version: 6.3
// The swift-tools-version declares the minimum version of Swift required to build this package.


// swift-tools-version: 6.3

import PackageDescription

let package = Package(
   name: "EasyNavigation",

   platforms: [
       .iOS(.v16),
       .macOS(.v13),
       .watchOS(.v9),
       .tvOS(.v16)
   ],

   products: [
       .library(
           name: "EasyNavigation",
           targets: ["EasyNavigation"]
       )
   ],

   targets: [
       .target(
           name: "EasyNavigation",
           path: "Sources/EasyNavigation"
       ),

       .testTarget(
           name: "EasyNavigationTests",
           dependencies: ["EasyNavigation"],
           path: "Tests/EasyNavigationTests"
       )
   ]
)
