# AdmobLibrary

Binary build of AdmobLibrary for apps: SwiftUI helpers for AdMob ads (banner, native, interstitial, rewarded, app open, picture-in-picture, squeezeback), Firebase Remote Config, mediation adapters and an in-app rating dialog.

This repository holds only the compiled `AdmobLibrary.xcframework`, its resources, `Package.swift` and the podspec. It does not contain Swift source.

## Requirements

- iOS 15.0+
- Xcode with Swift 6.0
- Swift Package Manager (from `1.3.0`) or CocoaPods

## Install

### Swift Package Manager (from `1.3.0`)

Package `AdmobLibrary` mang theo sẵn: Google Mobile Ads (+ UMP), 7 mediation adapter (AppLovin, Meta, IronSource, Mintegral, Pangle, Unity, Liftoff Monetize), Lottie, Tenjin, Firebase (Core, Analytics, RemoteConfig, Crashlytics, Messaging). App **không** cài riêng các thư viện này nữa. Chỉ SolarEngine phải cài bằng CocoaPods (SolarEngine chưa có Swift package).

#### Bước 1: Thêm package

Xcode: **File > Add Package Dependencies…**

- URL: `https://github.com/TienNguyen267/AdmobLibraryBinary.git`
- Dependency Rule: **Up to Next Major Version**, từ `1.3.0`
- Product: `AdmobLibrary`, thêm vào target app

Project dạng Swift package (`Package.swift`):

```swift
dependencies: [
    .package(url: "https://github.com/TienNguyen267/AdmobLibraryBinary.git", from: "1.3.0"),
],
targets: [
    .target(
        name: "YourApp",
        dependencies: [.product(name: "AdmobLibrary", package: "AdmobLibraryBinary")]
    ),
]
```

#### Bước 2: Cài SolarEngine bằng CocoaPods

`Podfile` của app:

```ruby
platform :ios, '15.0'
use_frameworks! :linkage => :static

target 'YourApp' do
  pod 'SolarEngineSDKiOSInter', '~> 1.3.3'
end

# SolarEngine khai báo iOS 11.0, Xcode mới không build được: nâng lên 15.0.
post_install do |installer|
  installer.pods_project.targets.each do |t|
    t.build_configurations.each { |c| c.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '15.0' }
  end
end
```

```bash
pod install
```

Từ đó mở `YourApp.xcworkspace`, không mở `.xcodeproj`.

#### Bước 3: Cấu hình app

- Target app > Build Settings > **Other Linker Flags**: thêm `-ObjC` (Google Mobile Ads và các adapter cần).
- `Info.plist`: `GADApplicationIdentifier` (App ID AdMob) và `SKAdNetworkItems`, như khi dùng CocoaPods.
- Thêm `GoogleService-Info.plist` vào target, gọi `FirebaseApp.configure()` khi mở app.
- Crashlytics (upload dSYM): target app > Build Phases > **New Run Script Phase**:

```bash
"${BUILD_DIR%/Build/*}/SourcePackages/checkouts/firebase-ios-sdk/Crashlytics/run"
```

  Input Files của phase đó:

```text
${DWARF_DSYM_FOLDER_PATH}/${DWARF_DSYM_FILE_NAME}
${DWARF_DSYM_FOLDER_PATH}/${DWARF_DSYM_FILE_NAME}/Contents/Resources/DWARF/${PRODUCT_NAME}
${DWARF_DSYM_FOLDER_PATH}/${DWARF_DSYM_FILE_NAME}/Contents/Info.plist
$(TARGET_BUILD_DIR)/$(UNLOCALIZED_RESOURCES_FOLDER_PATH)/GoogleService-Info.plist
$(TARGET_BUILD_DIR)/$(EXECUTABLE_PATH)
```

Import trong code (Firebase import được luôn, không cần thêm package Firebase):

```swift
import AdmobLibrary
import FirebaseCore
import FirebaseMessaging
```

#### Chuyển từ CocoaPods sang SPM

1. Trong `Podfile`, xoá `pod 'AdmobLibrary'` và mọi pod mà package đã mang theo: `FirebaseCore`, `FirebaseAnalytics`, `FirebaseRemoteConfig`, `FirebaseCrashlytics`, `FirebaseMessaging`, `GoogleUtilities`, `GoogleDataTransport`, `nanopb`, `FirebaseABTesting`, `Google-Mobile-Ads-SDK`, `GoogleMobileAdsMediation*`, `lottie-ios`, `TenjinSDK`. Còn sót pod nào trong số này thì app bị link trùng (lỗi `duplicate symbol`).
2. Giữ `pod 'SolarEngineSDKiOSInter'` và `post_install` ở Bước 2, chạy `pod install`.
3. Làm Bước 1 và Bước 3.
4. Run Script Crashlytics cũ trỏ vào `Pods/FirebaseCrashlytics/run`: đổi sang đường dẫn SPM ở trên.

#### Cập nhật version

Xcode: **File > Packages > Update to Latest Package Versions**. Lên major mới (`2.x`) thì sửa Dependency Rule.

### CocoaPods

```ruby
pod 'AdmobLibrary',
  :git => 'https://github.com/TienNguyen267/AdmobLibraryBinary.git',
  :tag => '1.3.0'
```

Then:

```bash
pod install
```

CocoaPods Trunk became read-only on December 2nd 2026, so `1.2.0` and later are not on Trunk. Install them from the git tag as above. Versions up to `1.1.0` still install from Trunk, for example `pod 'AdmobLibrary', '1.1.0'`. From `1.0.6` onward, the pod downloads only the xcframework and resources from the public binary repo.

Do not pin versions `1.0.0`–`1.0.5`. Those specs still point at the private source repo and will fail for other developers.

Import trong code:

```swift
import AdmobLibrary
```
