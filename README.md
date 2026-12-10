# AdmobLibrary

Public binary distribution. This repository does not contain Swift source.

## Swift Package Manager

Add `https://github.com/TienNguyen267/AdmobLibraryBinary.git`, version `1.3.0`, product `AdmobLibrary`.

The package also brings Firebase (Core, Analytics, RemoteConfig, Crashlytics, Messaging). Do not add Firebase with CocoaPods too: the app would link it twice. For Crashlytics dSYM upload, add a Run Script phase: `"${BUILD_DIR%/Build/*}/SourcePackages/checkouts/firebase-ios-sdk/Crashlytics/run"`.

SolarEngineSDK has no Swift package. Add it with CocoaPods in the app:

```ruby
pod 'SolarEngineSDKiOSInter', '~> 1.3.3'
```

## CocoaPods

CocoaPods Trunk is read-only since December 2nd 2026. Install from the git tag:

```ruby
pod 'AdmobLibrary',
  :git => 'https://github.com/TienNguyen267/AdmobLibraryBinary.git',
  :tag => '1.3.0'
```
