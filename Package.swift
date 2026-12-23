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
      url: "https://moloco-ios-build.s3.amazonaws.com/moloco-sdk/MolocoSDK-4.14.0.zip",
      checksum: "03587028800c423aee4f2bd8aae5f45d02f23ecf417cf15deae11023031f9ed0"
    ),
    .binaryTarget(
      name: "MolocoCustomAdapter",
      url: "https://moloco-ios-build.s3.amazonaws.com/moloco-sdk/MolocoCustomAdapter-4.14.0.0.zip",
      checksum: "a7f55542eb8553dce46d16b536c18d527d7e73690ddaaf793ae9d6299f8a2039"
    ),
    // A binary target cannot declare dependencies, so this target links the
    // custom adapter together with the MolocoSDK binary it is built against.
    .target(
      name: "MolocoCustomAdapterWrapper",
      dependencies: ["MolocoSDK", "MolocoCustomAdapter"]
    )
  ]
)
