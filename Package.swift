// swift-tools-version: 5.9
import PackageDescription

let package = Package(
  name: "FrugaSDK",
  platforms: [
    .iOS("18.0"),
    .macOS("15.0")
  ],
  products: [
    .library(name: "FrugaSDK", targets: ["FrugaSDK", "FrugaSDKPlaidLink"])
  ],
  dependencies: [
    .package(url: "https://github.com/plaid/plaid-link-ios-spm.git", exact: "7.2.3")
  ],
  targets: [
    .binaryTarget(
      name: "FrugaSDK",
      url: "https://sdk.fruga.co.uk/apple/0.2.0/FrugaSDK.xcframework.zip",
      checksum: "04b5bdc579ee5a00e34223f93ad9e2456d069820bc4dff95fc01cfb8de5b67ea"
    ),
    .target(
      name: "FrugaSDKPlaidLink",
      dependencies: [
        "FrugaSDK",
        .product(
          name: "LinkKit",
          package: "plaid-link-ios-spm",
          condition: .when(platforms: [.iOS])
        )
      ],
      path: "Sources/FrugaSDKPlaidLink"
    )
  ]
)
