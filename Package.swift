// swift-tools-version: 5.6
import PackageDescription

let package = Package(
  name: "MolocoSDK",
  platforms: [.iOS(.v12)],
  products: [
    .library(name: "MolocoSDK", targets: ["MolocoSDK"]),
    .library(name: "MolocoCustomAdapter", targets: ["MolocoCustomAdapterWrapper"])
  ],
  targets: [
    .binaryTarget(
      name: "MolocoSDK",
      url: "https://moloco-ios-build.s3.amazonaws.com/moloco-sdk/MolocoSDK-4.13.1.zip",
      checksum: "e16e3cb1455e98b0822221d0816aed760311f56573894a0b1f5f72ed5695d9b7"
    ),
    .binaryTarget(
      name: "MolocoCustomAdapter",
      url: "https://moloco-ios-build.s3.amazonaws.com/moloco-sdk/MolocoCustomAdapter-4.13.1.0.zip",
      checksum: "73f5632946cee754c36d4beaa92d40bbde4ab7b84985b3da119a869926de04c2"
    ),
    // A binary target cannot declare dependencies, so this target links the
    // custom adapter together with the MolocoSDK binary it is built against.
    .target(
      name: "MolocoCustomAdapterWrapper",
      dependencies: ["MolocoSDK", "MolocoCustomAdapter"]
    )
  ]
)
