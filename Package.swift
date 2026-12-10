// swift-tools-version:5.9
// Package.swift of the public binary repo (TienNguyen267/AdmobLibraryBinary).
// Scripts/package-binary.sh copies this file there as Package.swift.
// SolarEngineSDK is not on Swift Package Manager: apps add it with CocoaPods
// (pod 'SolarEngineSDKiOSInter', '~> 1.3.3').
import PackageDescription

let package = Package(
  name: "AdmobLibrary",
  platforms: [.iOS(.v15)],
  products: [
    .library(name: "AdmobLibrary", targets: ["AdmobLibraryTarget"])
  ],
  dependencies: [
    .package(url: "https://github.com/googleads/swift-package-manager-google-mobile-ads.git", from: "13.13.0"),
    // Same Lottie version the binary is built against.
    .package(url: "https://github.com/airbnb/lottie-spm.git", exact: "4.6.1"),
    .package(url: "https://github.com/tenjin/tenjin-ios-sdk.git", from: "1.19.1"),
    .package(url: "https://github.com/firebase/firebase-ios-sdk.git", from: "12.14.0"),
    .package(url: "https://github.com/googleads/googleads-mobile-ios-mediation-applovin.git", from: "13.6.400"),
    .package(url: "https://github.com/googleads/googleads-mobile-ios-mediation-meta.git", from: "6.22.000"),
    .package(url: "https://github.com/googleads/googleads-mobile-ios-mediation-ironsource.git", from: "9.6.00000"),
    .package(url: "https://github.com/googleads/googleads-mobile-ios-mediation-mintegral.git", from: "8.1.700"),
    .package(url: "https://github.com/googleads/googleads-mobile-ios-mediation-pangle.git", from: "8.3.00700"),
    .package(url: "https://github.com/googleads/googleads-mobile-ios-mediation-unity.git", from: "4.20.100"),
    .package(url: "https://github.com/googleads/googleads-mobile-ios-mediation-liftoffmonetize.git", from: "7.7.700"),
  ],
  targets: [
    // Wrapper: a binary target cannot declare dependencies, so this one carries them and the resources.
    .target(
      name: "AdmobLibraryTarget",
      dependencies: [
        .target(name: "AdmobLibrary"),
        .product(name: "GoogleMobileAds", package: "swift-package-manager-google-mobile-ads"),
        .product(name: "Lottie", package: "lottie-spm"),
        .product(name: "TenjinSDK", package: "tenjin-ios-sdk"),
        // Firebase for the app too, so apps only add AdmobLibrary.
        // ABTesting, GoogleUtilities, GoogleDataTransport and nanopb come in through these.
        .product(name: "FirebaseCore", package: "firebase-ios-sdk"),
        .product(name: "FirebaseAnalytics", package: "firebase-ios-sdk"),
        .product(name: "FirebaseRemoteConfig", package: "firebase-ios-sdk"),
        .product(name: "FirebaseCrashlytics", package: "firebase-ios-sdk"),
        .product(name: "FirebaseMessaging", package: "firebase-ios-sdk"),
        .product(name: "AppLovinAdapterTarget", package: "googleads-mobile-ios-mediation-applovin"),
        .product(name: "MetaAdapterTarget", package: "googleads-mobile-ios-mediation-meta"),
        .product(name: "IronSourceAdapterTarget", package: "googleads-mobile-ios-mediation-ironsource"),
        .product(name: "MintegralAdapterTarget", package: "googleads-mobile-ios-mediation-mintegral"),
        .product(name: "PangleAdapterTarget", package: "googleads-mobile-ios-mediation-pangle"),
        .product(name: "UnityAdapterTarget", package: "googleads-mobile-ios-mediation-unity"),
        .product(name: "LiftoffMonetizeAdapterTarget", package: "googleads-mobile-ios-mediation-liftoffmonetize"),
      ],
      path: "Sources/AdmobLibrary",
      resources: [.process("Resources")],
      // No headers: the C file only exists so the wrapper target has a source.
      publicHeadersPath: "."
    ),
    .binaryTarget(name: "AdmobLibrary", path: "AdmobLibrary.xcframework"),
  ]
)
