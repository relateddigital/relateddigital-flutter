## 0.2.5

Android SDK tries to read appAliases from AndroidManifest.xml

## 0.2.6

- SpinToWin swipe option add.
- IOS recommendation filter fix.
- Multiple retention request fix.

## 0.2.7

- Prevent potential concurrent identical subscription requests
- Add app version parameter to Visilabs requests

## 0.3.0

- Push notification deliver requests add.
- getPushMessages method add to access payloads in the last 30 days
- Graylog integration for debug purpose
- SpinToWin result requests add.
- SpinToWin swipe feature add.
- OM.appVersion value add to Visilabs requests.

## 0.4.0

- Push notification deliver requests convert to optional
- requestIDFA method add
- sendLocationPermission method add
- Custom font for In-app messages add
- Custom close button action for In-app messages add
- Push permission parameter add
- Product Stat Notifier Targeting Action add
- Half-Screen In-app message type add
- getStoryViewAsync method add
- Add static codes to SpinToWin report request
- Add remote config feature
- Add trackRecommendationClick method 
- Add widgetTitle property to VisilabsRecommendationResponse class
- Improvements for Android 12 compatibility
- Huawei push notification suport add

## 0.4.1

- OM.pushnotifystatus parameter add

## 0.4.2

- removeUserProperty and setEmailWithPermit added

## 0.4.3

- registerEmail method convert to async

## 0.4.4

- Provisional push notification authorization update for iOS 15.1 and later.
- Story label color fix
- Add custom font feature to spintowin action
- Support for gif files

## 0.4.5

- Spin to Win started to support custom font type
- Scratch to Win started to support custom font type
- Mail Subs Form started to support custom font type

## 0.4.6

- In-App Carousel messages add

## 0.4.7

- Removed placeholder from feedback form
- Added the ability to add title and message background color for 5. template
- Added redirect feature to application settings when clicking the button for 5. template

## 0.4.8

- Update Huawei agconnect v1.6.0
- Fix for getting Huawei token

## 0.4.9

- New Feature : Spin-to-Win Code Banner
- Adds new parameters to customize Spin-to-Win

## 0.5.0

- New Feature : Drawer in-app
- Video support for in-app templates

## 0.5.1

- (iOS & Android) New Optional Feature : You can add countdown timer to stories
- (iOS & Android) New Optional Feature : You can define different links to different spin-to-win slices
- (iOS & Android) Fix on SpinToWin UI
- (Android) Fix for multiple transactional notifications (To show them all in the notification center)
- (Android) Make the SDK compatible with Android API 32
- (Android) Makes notification priority customizable via EuroMobileManager.setNotificationPriority() method
- (iOS) The problem of saving the push message when there is no title has been fixed.
- (iOS) Public getUser method add

## 0.5.2

- OM.lvps repetition fix
- Bug Fix : SpinToWin color with alpha value - bug fix
- SpinToWin deep link

## 0.5.4

- Null-Safety Add

## 0.5.5

- Huawei dependencies removed
- New Feature : Silent Push
- Native Sdk versions updated

## 0.5.6

- Added trackRecommendationClick function
- Recommendation response model updated
- Native sdk versions updated

## 0.5.7

- Sdk type added
- iOS checkbox error fixed
- Native sdk versions updated

## 0.5.8

- Android Jitpack url added

## 0.5.9

- Native SDK version update

## 0.6.0

- Android Native SDK version update
- App > build.gradle > defaultconfig:targetsdkversion to 34 minsdkversion 23
- SpinToWin action copy button fix

## 0.6.1

- Android setEmailPermission function mapping

## 0.6.2

- Close button added to Drawer
- App Banner feature added

## 0.6.3

- Custom notification icon(Android)
- Notification permission dialog(Android)
- Native sdk version update

## 0.6.4

- New init request model parameters

```
useNotificationLargeIcon: true
androidIconName: 'ic_launcher'
```

Example;

```
RDInitRequestModel(
    appAlias: Platform.isIOS ? 'ios-app-alias' : 'android-app-alias',
    huaweiAppAlias: 'huawei-app-alias', // pass empty String if your app does not support HMS
    androidPushIntent: 'com.test.MainActivity', // Android only
    organizationId: 'ORG_ID',
    siteId: 'SITE_ID',
    dataSource: 'DATA_SOURCE',
    maxGeofenceCount: 20,  // iOS only
    geofenceEnabled: true,
    inAppNotificationsEnabled: true,
    logEnabled: true,
    isIDFAEnabled: true,  // iOS only
    useNotificationLargeIcon: true,
    androidIconName: 'ic_launcher',
  );
```

## 0.6.5

- Remove default notificaiton icon

## 0.6.6

- iOS 26 bug fix

## 0.6.7

- Version Update

## 0.6.8

- Recommendation payload fix

## 0.6.9

- New Feature: Notification Bell

## 0.7.0

- Bug fix and version update

## 0.7.1

- New features for banner stories

## 0.7.2

- Notif Bell, drawer and half screen inapp fix

## 0.7.3

- Native version update(half screen inapp fix)

## 0.7.4

- Native version update
- Copy icon changed
- Fixed inapp impressions

## 0.7.5

- Full screen popup

## 0.7.6

- Added `requestLocationPermission()` method that guides the user through the full location permission flow required for geofencing.
  - **iOS:** Requests *When In Use* permission first; if already granted, upgrades to *Always Allow*. Calls `sendLocationPermission` automatically afterwards.
  - **Android:** Requests foreground location (`ACCESS_FINE_LOCATION` / `ACCESS_COARSE_LOCATION`) first; once granted, requests `ACCESS_BACKGROUND_LOCATION` on Android 10+. Calls `sendLocationPermission` automatically afterwards.
- Updated README with detailed geofencing setup instructions for both iOS and Android, including a new *Location Permission* section with usage examples for `requestLocationPermission` and `sendLocationPermission`.
- Fixed Android Visilabs geofence class package names (`com.visilabs.android.gps.geofence` → `com.visilabs.gps.geofence`) in README setup guide.
- Updated example Visilabs URLs from `http` to `https` in README.

## 0.7.7

- New feature: Countdown timer

## 0.7.8

- Minor bug fixes

## 0.7.9

- NPS Feedback Keyboard Bug Fix

## 0.8.0

- New: Slider Drawer
- Fix: App Banner, banner story

## 0.8.1

- Android: Added `RelatedDigitalFCMHelper` so apps that already own a `FirebaseMessagingService` (`firebase_messaging`, OneSignal, or a custom service) can forward Related Digital payloads without a second FCM service.
- iOS: Assigned `UNUserNotificationCenter` delegate only when the host has not set one, and added `RelatedDigitalPushHandler` so apps with their own delegate can forward Related Digital clicks.
- README: Documented official coexistence setup for FCM/OneSignal on Android and iOS, and removed the duplicate `EuroFirebaseMessagingService` app-manifest instruction.

## 0.8.2

- Half Screen Close Button Fix
- New recommendation parameters added

## 0.8.3

- Notification Bell close button fix

## 0.9.0

- **Breaking:** iOS now uses Swift Package Manager (SPM) only. CocoaPods support and the podspec were removed. Existing apps should follow [MIGRATION.md](MIGRATION.md).
- **Breaking:** Requires Flutter 3.41 or later. Apps on older Flutter versions stay on 0.8.3.
- **Breaking:** iOS apps with a Notification Service or Notification Content extension must add the `Euromsg` Swift package to those targets when they move to SPM.
- iOS: Updated VisilabsIOS to 4.5.9 and Euromsg to 2.8.8. Euromsg 2.8.8 is required for carousel notifications to work with SPM.
- iOS: Removed the Objective-C `RelatedDigitalPlugin` class. The plugin class is `SwiftRelatedDigitalPlugin`; apps that use `GeneratedPluginRegistrant` do not need to change anything.
- Android: Updated visilabs-android to 6.7.9 and euromessage-android to 0.10.003.
- Android: Added R8 rules to the plugin, so release builds with code shrinking on (the Flutter default) build and show in-app messages and stored notifications correctly. Apps do not need to add their own rules.
