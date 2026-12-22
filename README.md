<p align="center">
  <img src="https://raw.githubusercontent.com/relateddigital/relateddigital-flutter/master/screenshots/related-digital-logo.svg" width="400px;"/>
</p>

[![pub package](https://img.shields.io/pub/v/relateddigital_flutter.svg)](https://pub.dartlang.org/packages/relateddigital_flutter)

# Table of Contents

- [Table of Contents](#table-of-contents)
- [Introduction](#introduction)
  - [Requirements](#requirements)
- [Installation](#installation)
  - [Platform-Integration](#platform-integration)
    - [Android](#android)
    - [iOS](#ios)
- [Usage](#usage)
  - [Initializing](#initializing)
  - [Push Notifications](#push-notifications)
    - [Requesting Permission \& Retrieving Token](#requesting-permission--retrieving-token)
      - [IOS](#ios-1)
    - [Carousel Push Notifications](#carousel-push-notifications)
      - [IOS](#ios-2)
    - [Set Push Permit](#set-push-permit)
    - [Get-Payload-List](#get-payload-list)
    - [Using with other push providers (FCM or any other provider)](#using-with-other-push-providers-fcm-or-any-other-provider)
  - [Data Collection](#data-collection)
    - [Sign Up](#sign-up)
    - [Login](#login)
    - [Page View](#page-view)
    - [Product View](#product-view)
    - [Add to Cart](#add-to-cart)
    - [Product Purchase](#product-purchase)
    - [Product Category Page View](#product-category-page-view)
    - [In App Search](#in-app-search)
    - [Banner Click](#banner-click)
    - [Add To Favorites](#add-to-favorites)
    - [Remove from Favorites](#remove-from-favorites)
    - [Logout](#logout)
  - [Targeting Actions](#targeting-actions)
    - [In-App Messaging](#in-app-messaging)
    - [Story](#story)
    - [App Banner](#app-banner)
    - [Geofencing](#geofencing)
      - [IOS](#ios-3)
      - [Android](#android-1)
    - [Location Permission](#location-permission)
    - [Recommendation](#recommendation)
      - [Recommendation Response](#recommendation-response)
    - [App Tracking](#app-tracking)





# Introduction

This library is the official Flutter SDK of Related Digital.





## Requirements

- Flutter 3.41 or later (3.44 or later recommended: Swift Package Manager is on by default)
- iOS 15.0 or later
- Android API level 21 or later





# Installation

- Edit your project's `pubspec.yaml` file:

```yaml
dependencies:
    relateddigital_flutter: ^0.9.0
```
- Run `flutter pub get`

- Upgrading an existing iOS app from 0.8.x or older? Follow the [Swift Package Manager migration guide](MIGRATION.md).

- Import the package:

```dart
import 'package:relateddigital_flutter/relateddigital_flutter.dart';
```





## Platform-Integration


### Android

- Add below line to your `android/build.gradle` file's both `repositories` sections.

```gradle
maven {url 'https://jitpack.io'}
```

- Add the following lines to the `dependencies` section in `project/build.gradle`

```gradle
classpath 'com.google.gms:google-services:4.3.10'
```

- Add the following lines to the end of `app/build.gradle`

```gradle
apply plugin: 'com.google.gms.google-services'
```

- If you are using Kotlin, add the following line to `settings.gradle.kts` `plugins` section.
```gradle
plugins {
    ...
    id("com.google.gms.google-services") version "4.4.0" apply false
}
```

- Change your minSdkVersion to 21.

- Change your targetSdkVersion and compileSdkVersion to 34.


- **Do not** add `EuroFirebaseMessagingService` or any other `com.google.firebase.MESSAGING_EVENT` service for Related Digital. The plugin already registers `com.relateddigital.flutter.RelatedDigitalMessagingService` through its own AndroidManifest. Adding a second FCM service in your app manifest will compete with it and one of the two will silently stop receiving messages. If an older README led you to declare `EuroFirebaseMessagingService` in the app, remove it.

- If your app already uses `firebase_messaging` or another FCM library, skip this default service and follow [Using with other push providers (FCM or any other provider)](#using-with-other-push-providers-fcm-or-any-other-provider).

- Add below meta-data parameters in your **AndroidManifest.xml**
```xml

<meta-data android:name="GoogleAppAlias" android:value="google-app-alias" />
<meta-data android:name="HuaweiAppAlias" android:value="huawei-app-alias" />

<meta-data android:name="VisilabsOrganizationID" android:value="VisilabsOrganizationID" />
<meta-data android:name="VisilabsSiteID" android:value="VisilabsSiteID" />
<meta-data android:name="VisilabsSegmentURL" android:value="https://lgr.visilabs.net" />
<meta-data android:name="VisilabsDataSource" android:value="VisilabsDataSource" />
<meta-data android:name="VisilabsRealTimeURL" android:value="https://rt.visilabs.net" />
<meta-data android:name="VisilabsChannel" android:value="Android" />
<meta-data android:name="VisilabsGeofenceURL" android:value="https://s.visilabs.net/geojson" />
<meta-data android:name="VisilabsGeofenceEnabled" android:value="true" />

<!-- Parameters below are optional -->

<meta-data android:name="VisilabsRequestTimeoutInSeconds" android:value="30" />
<meta-data android:name="VisilabsRESTURL" android:value="VisilabsRESTURL" />
<meta-data android:name="VisilabsEncryptedDataSource" android:value="VisilabsEncryptedDataSource" />
<meta-data android:name="VisilabsTargetURL" android:value="https://s.visilabs.net/json" />
<meta-data android:name="VisilabsActionURL" android:value="https://s.visilabs.net/actjson" />
```

- Add `google-services.json` file to your application’s `app` directory.

- If your app supports `HMS` add `agconnect-services.json` file to your application’s `app` directory.


### iOS

The native iOS SDKs are installed with **Swift Package Manager (SPM)**. CocoaPods trunk has been read-only since 2 December 2026, so new native versions are no longer published there. If your app still uses CocoaPods, see the [migration guide](MIGRATION.md).

- Make sure SPM is on. It is on by default in Flutter 3.44 and later. For Flutter 3.41–3.43, or if you turned it off before, run:

```bash
flutter config --enable-swift-package-manager
```

- Set the iOS deployment target of the **Runner** project and target to **15.0** or higher.

- Run `flutter build ios --config-only` once. Flutter adds the plugin, **VisilabsIOS** and **Euromsg** to Runner; you do not need to add them yourself.

- In your project directory, open the file `ios/Runner.xcworkspace` with Xcode.

- Enable `Push Notifications` and `Background Modes->Remote Notifications` capabilities.

![Xcode Push Capability](https://github.com/relateddigital/relateddigital-flutter/blob/master/screenshots/xcode-push-capability.png)

- In Xcode, add a new **Notification Service Extension** target and name it **NotificationService**. NotificationServiceExtension allows your iOS application to receive rich notifications with images, videos, and badges. It's also required for Related Digital's analytics features and to store and access notification payloads of the last 30 days.

- Add the **Euromsg** package to the extension. Extension targets do not get the plugin's packages automatically.
    - In Xcode, choose **File > Add Package Dependencies...**
    - Enter `https://github.com/relateddigital/euromessage-ios.git`
    - Set **Dependency Rule** to **Up to Next Major Version** and enter `2.8.8`. The plugin decides the exact version, so you do not have to change this on every plugin update.
    - Add the **Euromsg** product to the **NotificationService** target. Do not add it to Runner.

- Set **NotificationService** target's deployment target to iOS 15.0.
  
- Replace **NotificationService.swift** file content with the code below.

```swift
import UserNotifications
import Euromsg

class NotificationService: UNNotificationServiceExtension {

    var contentHandler: ((UNNotificationContent) -> Void)?
    var bestAttemptContent: UNMutableNotificationContent?

    override func didReceive(_ request: UNNotificationRequest, withContentHandler contentHandler: @escaping (UNNotificationContent) -> Void) {
        self.contentHandler = contentHandler
        bestAttemptContent = (request.content.mutableCopy() as? UNMutableNotificationContent)
        Euromsg.configure(appAlias: "ios-app-alias", enableLog: true)
        Euromsg.didReceive(bestAttemptContent, withContentHandler: contentHandler)
    }

    override func serviceExtensionTimeWillExpire() {
        guard let contentHandler = self.contentHandler else {
            return;
        }
        guard let bestAttemptContent = self.bestAttemptContent else {
            return;
        }
        contentHandler(bestAttemptContent)
    }
}
```

If the app also uses Firebase Cloud Messaging or another push SDK, do not use this extension as-is. Follow [Using with other push providers (FCM or any other provider)](#using-with-other-push-providers-fcm-or-any-other-provider) so non-Related Digital payloads are forwarded to the other provider.

- Enable `App Groups` Capability for your targets. App Groups allow your app to execute code when a notification is recieved, even if your app is not active. This is required for Related Digital's analytics features and to store and access notification payloads of the last 30 days.

    - In your Main App Target go to `Signing & Capabilities > All`. 
    - Click `+ Capability` if you do not have App Groups in your app yet.
    - Select App Groups.
    - Under App Groups click the `+` button.
    - Set the `App Groups` container to be `group.BUNDLE_ID.relateddigital` where `BUNDLE_ID` is the same as set in `Bundle Identifier`.
    - Press OK.
    - In the NotificationServiceExtension Target
    - Go to `Signing & Capabilities > All`
    - Click `+ Capability` if you do not have App Groups in your app yet.
    - Select App Groups
    - In the NotificationContentExtension Target go to `Signing & Capabilities` > All`.
    - Click `+ Capability`.
    - Select App Groups
    - Under App Groups click the `+` button.
    - Set the `App Groups` container to be `group.BUNDLE_ID.relateddigital` where `BUNDLE_ID` is the same as your Main App Target `Bundle Identifier`. Do Not Include `NotificationServiceExtension` and `NotificationContentExtension`.
    - Press OK

![App Groups](https://github.com/relateddigital/relateddigital-flutter/blob/master/screenshots/appgroups.png)

![App Groups Name](https://github.com/relateddigital/relateddigital-flutter/blob/master/screenshots/appgroups-name.png)



- If you want to use **AdvertisingTrackingID** with **isIDFAEnabled** parameter (see [Usage](#Usage) below), you need to add this key to your **Info.plist** file for iOS 14 and above. 
```xml
<key>NSUserTrackingUsageDescription</key>
<string>We use advertising identifier!</string>
```

#### Troubleshooting

##### Xcode Build Cycle Error

If you encounter this error:
```
Error (Xcode): Cycle inside Runner; building could produce unreliable results.
```

**Cause:** This occurs when build phases are in the wrong order, creating a circular dependency:
- "Thin Binary" script runs first
- "Embed Foundation Extensions" runs after

**Solution:** Reorder the Runner build phases:

1. Open your Xcode project
2. Select the Runner target
3. Go to Build Phases
4. Reorder the phases so that:
   - **Embed Foundation Extensions** comes first
   - **Thin Binary** comes after



# Usage





## Initializing

Import the library

```dart
import 'package:relateddigital_flutter/relateddigital_flutter.dart';
import 'package:relateddigital_flutter/request_models.dart';
import 'package:relateddigital_flutter/response_models.dart';
```

Initialize the library

```dart
final RelateddigitalFlutter relatedDigitalPlugin = RelateddigitalFlutter();

@override
void initState() {
  super.initState();
  initLib();
}

Future<void> initLib() async {
  var initRequest = RDInitRequestModel(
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

  await relatedDigitalPlugin.init(initRequest, _readNotificationCallback);
}

void _readNotificationCallback(dynamic result) {
  print(result);
}
```





## Push Notifications


### Requesting Permission & Retrieving Token

Add the lines below to request push notification permission and retrieve token.

#### IOS
- Instead of having to prompt the user for permission to send them push notifications, your app can request provisional authorization. In order to enable provisional authorization, you should set `isProvisional` parameter of `requestPermission` method to `true`.

```dart
String token = '-';

void _getTokenCallback(RDTokenResponseModel result) {
  if(result != null && result.deviceToken != null && result.deviceToken.isNotEmpty) {
    setState(() {
      token = result.deviceToken;
    });
  }
  else {
    setState(() {
      token = 'Token not retrieved';
    });
  }
}

Future<void> requestPermission() async {
  await relatedDigitalPlugin.requestPermission(_getTokenCallback, isProvisional: true);
}
```



### Carousel Push Notifications
To be able to receive push notifications with carousel, follow the steps below.

#### IOS
- In Xcode, add a new **Notification Content Extension** target and name it **NotificationContent**.
- Select the **NotificationContent** target, go to **General > Frameworks and Libraries**, click **+** and add **Euromsg**. If it is not in the list, add the package first as described in the [iOS setup](#ios).
- Set **NotificationContent** target's deployment target to iOS 15.0.
- Delete **MainInterface.storyboard** and **NotificationContent.swift** files. Then create a swift file named **EMNotificationViewController.swift** under the NotificationContent folder.
- Replace **EMNotificationViewController.swift** file content with the code below.
```swift
import UIKit
import UserNotifications
import UserNotificationsUI
import Euromsg

@objc(EMNotificationViewController)
class EMNotificationViewController: UIViewController, UNNotificationContentExtension {
    
    let carouselView = EMNotificationCarousel.initView()
    var completion: ((_ url: URL?, _ bestAttemptContent: UNMutableNotificationContent?) -> Void)?
    
    var notificationRequestIdentifier = ""
    
    func didReceive(_ notification: UNNotification) {
        notificationRequestIdentifier = notification.request.identifier
        Euromsg.configure(appAlias: "relateddigital-flutter-example-ios", launchOptions: nil, enableLog: true)
        carouselView.didReceive(notification)
    }
    func didReceive(_ response: UNNotificationResponse, completionHandler completion: @escaping (UNNotificationContentExtensionResponseOption) -> Void) {
        carouselView.didReceive(response, completionHandler: completion)

    }
    override func loadView() {
        completion = { [weak self] url, bestAttemptContent in
            if let identifier = self?.notificationRequestIdentifier {
                UNUserNotificationCenter.current().removeDeliveredNotifications(withIdentifiers: [identifier])
                UNUserNotificationCenter.current().getDeliveredNotifications(completionHandler: { notifications in
                    bestAttemptContent?.badge =  NSNumber(value: notifications.count)
                })
            }
            if let url = url {
                if #available(iOSApplicationExtension 12.0, *) {
                    self?.extensionContext?.dismissNotificationContentExtension()
                }
                self?.extensionContext?.open(url)
            } else {
                if #available(iOSApplicationExtension 12.0, *) {
                    self?.extensionContext?.performNotificationDefaultAction()
                }
            }
        }
        carouselView.completion = completion
        carouselView.delegate = self
        self.view = carouselView
    }
}

/**
 Add if you want to track which carousel element has been selected
 */
extension EMNotificationViewController: CarouselDelegate {
    
    func selectedItem(_ element: EMMessage.Element) {
        // Add your work...
        print("Selected element is => \(element)")
    }
    
}
```

- In your **NotificationContent/Info.plist** add below section

```xml
<key>NSExtension</key>
<dict>
    <key>NSExtensionAttributes</key>
    <dict>
        <key>UNNotificationExtensionCategory</key>
        <string>carousel</string>
        <key>UNNotificationExtensionDefaultContentHidden</key>
        <false />
        <key>UNNotificationExtensionInitialContentSizeRatio</key>
        <real>1</real>
        <key>UNNotificationExtensionUserInteractionEnabled</key>
        <true />
    </dict>
    <key>NSExtensionPointIdentifier</key>
    <string>com.apple.usernotifications.content-extension</string>
    <key>NSExtensionPrincipalClass</key>
    <string>NotificationContent.EMNotificationViewController</string>
</dict>
```

### Set Push Permit
You can only call `setNotificationPermission` method to enable or disable push notifications for the application. 

```dart
relatedDigitalPlugin.setNotificationPermission(true);
```

### Get-Payload-List
You can access payload list of last 30 days if you have completed iOS `NotificationServiceExtension` and `App Groups` setup. Using `getPushMessages` method you can access these payloads

```dart
PayloadListResponse payloadListResponse = await relatedDigitalPlugin.getPushMessages();
```


### Using with other push providers (FCM or any other provider)

Use this section when the app already has its own push stack (`firebase_messaging`, a custom `FirebaseMessagingService`, or similar) **and** Related Digital push.

Android delivers `com.google.firebase.MESSAGING_EVENT` to **one** `FirebaseMessagingService`. iOS allows **one** `UNUserNotificationCenterDelegate`. Intent-filter priority does **not** make two FCM services work together; it only picks a winner. The supported integration is: **your app owns the FCM service / notification delegate, and forwards Related Digital payloads to this SDK.**

Do not call both `relatedDigitalPlugin.requestPermission` and another SDK's permission API for the same prompt. Request permission from one place; both stacks can still receive the resulting APNs/FCM token.

If you only use Related Digital push, skip this section and keep the default Android service from [Android](#android).

Send Related Digital campaigns with the token from `requestPermission` (iOS: APNs hex, Android: FCM). Send Firebase Console tests with the FCM token from `FirebaseMessaging.instance.getToken()` — never paste the iOS APNs hex into Firebase.

This SDK renders Related Digital rich push (image, carousel). Foreground FCM banners and FCM images are your existing FCM code; the helper does not draw them.

#### Android

1. Add `xmlns:tools="http://schemas.android.com/tools"` to the `<manifest>` tag if it is not already there.

2. Remove the plugin FCM service so your service is the only one that receives messages. If you extend `FlutterFirebaseMessagingService`, also remove FlutterFire's default service so you do not end up with two services again.

```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android"
    xmlns:tools="http://schemas.android.com/tools">
    <application>
        <service
            android:name="com.relateddigital.flutter.RelatedDigitalMessagingService"
            tools:node="remove" />

        <!-- Only if your router extends FlutterFirebaseMessagingService -->
        <service
            android:name="io.flutter.plugins.firebase.messaging.FlutterFirebaseMessagingService"
            tools:node="remove" />

        <service
            android:name=".RouterFCMService"
            android:exported="false">
            <intent-filter>
                <action android:name="com.google.firebase.MESSAGING_EVENT" />
            </intent-filter>
        </service>
    </application>
</manifest>
```

3. Create `RouterFCMService` next to `MainActivity`. Related Digital messages must be handled natively (carousel / image). Other messages go to your existing provider. The Java sample is the same API in Kotlin.

**`firebase_messaging` (recommended when you already use FlutterFire):**

```java
package com.yourapp;

import androidx.annotation.NonNull;

import com.google.firebase.messaging.RemoteMessage;
import com.relateddigital.flutter.RelatedDigitalFCMHelper;

import io.flutter.plugins.firebase.messaging.FlutterFirebaseMessagingService;

public class RouterFCMService extends FlutterFirebaseMessagingService {
    @Override
    public void onMessageReceived(@NonNull RemoteMessage remoteMessage) {
        if (RelatedDigitalFCMHelper.isRelatedDigitalMessage(remoteMessage)) {
            RelatedDigitalFCMHelper.onMessageReceived(this, remoteMessage);
            return;
        }
        super.onMessageReceived(remoteMessage);
    }

    @Override
    public void onNewToken(@NonNull String token) {
        RelatedDigitalFCMHelper.onNewToken(this, token);
        super.onNewToken(token);
    }
}
```

**Your own `FirebaseMessagingService` (no FlutterFire service):**

```java
package com.yourapp;

import androidx.annotation.NonNull;

import com.google.firebase.messaging.FirebaseMessagingService;
import com.google.firebase.messaging.RemoteMessage;
import com.relateddigital.flutter.RelatedDigitalFCMHelper;

public class RouterFCMService extends FirebaseMessagingService {
    @Override
    public void onMessageReceived(@NonNull RemoteMessage remoteMessage) {
        if (RelatedDigitalFCMHelper.isRelatedDigitalMessage(remoteMessage)) {
            RelatedDigitalFCMHelper.onMessageReceived(this, remoteMessage);
            return;
        }
        // Existing FCM handling
    }

    @Override
    public void onNewToken(@NonNull String token) {
        RelatedDigitalFCMHelper.onNewToken(this, token);
        // Existing token handling
    }
}
```

**Any other provider in the same router:** keep a single service. After the Related Digital check, handle that provider’s payloads with its own API. Do not register a second `FirebaseMessagingService` next to this router. Always call `RelatedDigitalFCMHelper.onNewToken` in `onNewToken` in addition to the other provider’s token callback. The Android FCM token is shared; Related Digital and your own backend both subscribe to the same token.

#### iOS

If the host never assigns `UNUserNotificationCenter.current().delegate`, the plugin assigns itself so Related Digital-only apps keep receiving taps and foreground presentation. Flutter does **not** do this automatically.

If **your app** uses its own `UNUserNotificationCenterDelegate` (`AppDelegate`, `firebase_messaging`, or any other provider), set that delegate **before** `super.application(...)` so the plugin does not take it over.

`super.userNotificationCenter(...)` forwards the same call to **every** Flutter plugin in the chain (this SDK and `firebase_messaging`). This plugin already runs `handlePush` for Related Digital taps and **always** calls `completionHandler`. Call `handlePush` in AppDelegate only if you do **not** call `super`; calling both sends open tracking twice.

Pass a first-wins wrapper into `super`. Both plugins complete the same handler; iOS allows that only once. If you call `completionHandler` yourself, do not also call `super` for that invocation.

Native methods (use `handlePush` only when `super` is not called):

- `RelatedDigitalPushHandler.isRelatedDigitalPayload(_:)`
- `RelatedDigitalPushHandler.handlePush(_:)` — click / open tracking (`Euromsg.handlePush`)
- `RelatedDigitalPushHandler.registerToken(_:)` — APNs `Data` from `didRegisterForRemoteNotificationsWithDeviceToken`, not the FCM string

On iOS, Related Digital uses the **APNs** device token. Firebase uses a different **FCM** token mapped from the same APNs token. Both can be registered. If you disable Firebase swizzling (`FirebaseAppDelegateProxyEnabled = NO`), set `Messaging.messaging().apnsToken` yourself. Put the APNs hex in the Related Digital panel and the FCM string in Firebase Console.

**`AppDelegate.swift` when you own the notification delegate:**

```swift
import UIKit
import Flutter
import UserNotifications
import relateddigital_flutter

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)
    UNUserNotificationCenter.current().delegate = self // before super, so the plugin does not take over
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  override func application(_ application: UIApplication,
                            didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
    RelatedDigitalPushHandler.registerToken(deviceToken) // APNs Data only, not Firebase getToken()
    super.application(application, didRegisterForRemoteNotificationsWithDeviceToken: deviceToken)
  }

  override func userNotificationCenter(_ center: UNUserNotificationCenter,
                                       didReceive response: UNNotificationResponse,
                                       withCompletionHandler completionHandler: @escaping () -> Void) {
    // Do not call handlePush here: the plugin does it for RD payloads when super runs.
    super.userNotificationCenter(center, didReceive: response,
                                 withCompletionHandler: firstCall(completionHandler))
  }

  override func userNotificationCenter(_ center: UNUserNotificationCenter,
                                       willPresent notification: UNNotification,
                                       withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
    super.userNotificationCenter(center, willPresent: notification,
                                 withCompletionHandler: firstCall(completionHandler))
  }

  private func firstCall<T>(_ handler: @escaping (T) -> Void) -> (T) -> Void {
    var done = false
    return { value in
      guard !done else { return }
      done = true
      handler(value)
    }
  }

  private func firstCall(_ handler: @escaping () -> Void) -> () -> Void {
    var done = false
    return {
      guard !done else { return }
      done = true
      handler()
    }
  }
}
```

If `import relateddigital_flutter` is not available from Runner, set Runner `IPHONEOS_DEPLOYMENT_TARGET` to **15.0** and run `flutter build ios --config-only` again. Only forward when `userInfo["emPushSp"]` or `userInfo["pushId"]` is present, and then complete the handler yourself without `super`.

Call `super` in `didRegisterForRemoteNotificationsWithDeviceToken` so other Flutter plugins still receive the APNs token. For `didReceive` / `willPresent`, either `super` plus the first-wins wrapper above, or complete once yourself with no `super` — not both.

**Notification Service Extension** (rich push + other-provider images):

```swift
import UserNotifications
import Euromsg
import FirebaseMessaging

class NotificationService: UNNotificationServiceExtension {
    var contentHandler: ((UNNotificationContent) -> Void)?
    var bestAttemptContent: UNMutableNotificationContent?

    override func didReceive(_ request: UNNotificationRequest,
                             withContentHandler contentHandler: @escaping (UNNotificationContent) -> Void) {
        self.contentHandler = contentHandler
        bestAttemptContent = (request.content.mutableCopy() as? UNMutableNotificationContent)

        guard let bestAttemptContent = bestAttemptContent else { return }

        var userInfo = bestAttemptContent.userInfo
        if userInfo["emPushSp"] != nil || userInfo["pushId"] != nil {
            userInfo.removeValue(forKey: "fcm_options")
            bestAttemptContent.userInfo = userInfo
            Euromsg.configure(appAlias: "ios-app-alias", enableLog: true)
            Euromsg.didReceive(bestAttemptContent, withContentHandler: contentHandler)
        } else {
            Messaging.serviceExtension().populateNotificationContent(bestAttemptContent,
                                                                     withContentHandler: contentHandler)
        }
    }

    override func serviceExtensionTimeWillExpire() {
        if let contentHandler = contentHandler, let bestAttemptContent = bestAttemptContent {
            contentHandler(bestAttemptContent)
        }
    }
}
```

Add the **FirebaseMessaging** product of `https://github.com/firebase/firebase-ios-sdk` to the `NotificationService` target next to **Euromsg**. Use **Up to Next Major Version** with the Firebase major version your `firebase_messaging` plugin uses. For any other provider, use that SDK’s NSE helper in the `else` branch instead of `Messaging.serviceExtension()`.

If you only use Related Digital push, keep the [default NotificationService example](#ios) (`Euromsg.didReceive` for every payload). Do not add Firebase to the extension unless another provider needs it.

Carousel still needs the [Notification Content Extension](#carousel-push-notifications); the NSE `else` branch only attaches the other provider’s images.

**Check:** one Android `MESSAGING_EVENT` service and one iOS notification delegate; RD payloads (`emPushSp` / `pushId`) go to this SDK, everything else to your FCM or other-provider code; iOS RMC uses APNs hex, Firebase uses FCM token.


## Data Collection

Related Digital uses events to collect data from mobile applications. The developer needs to implement the methods provided by SDK. `customEvent`  is a generic method to track user events. `customEvent`  takes 2 parameters: pageName and properties.

* **pageName** : The current page of your application. If your event is not related to a page view, you should pass a value related to the event. If you pass an empty **String** the event would be considered invalid and discarded.
* **parameters** : A collection of key/value pairs related to the event. If your event does not have additional data apart from page name, passing an empty **Map** acceptable.

Some of the most common events:


### Sign Up

```dart
String userId = 'userId';
// optional
Map<String, String> properties = {
  'OM.b_sgnp':'1'
};

await relatedDigitalPlugin.signUp(userId, properties: properties);
```


### Login

```dart
String userId = 'userId';
// optional
Map<String, String> properties = {
  'OM.b_login':'1'
};

await relatedDigitalPlugin.login(userId, properties: properties);
```


### Page View

Use the following implementation of `customEvent`  method to record the page name the visitor is currently viewing. You may add extra parameters to properties  **Map** or you may leave it empty.

```dart
String pageName = 'Page Name';
Map<String, String> parameters = {};
await relatedDigitalPlugin.customEvent(pageName, parameters);
```


### Product View

Use the following implementation of `customEvent`  when the user displays a product in the mobile app.

```dart
String pageName = 'Product View';
Map<String, String> parameters = {
  'OM.pv' : productCode, 
  'OM.pn' : productName, 
  'OM.ppr' : productPrice, 
  'OM.pv.1' : productBrand, 
  'OM.inv': inventory // Number of items in stock
};
relatedDigitalPlugin.customEvent(pageName, parameters);
```


### Add to Cart

Use the following implementation of `customEvent`  when the user adds items to the cart or removes.

```dart
String pageName = 'Cart';
Map<String, String> parameters = {
  'OM.pbid' : basketID, 
  'OM.pb' : 'Product1 Code;Product2 Code', 
  'OM.pu' : 'Product1 Quantity;Product2 Quantity', 
  'OM.ppr' : 'Product1 Price*Product1 Quantity;Product2 Price*Product2 Quantity'
};
relatedDigitalPlugin.customEvent(pageName, parameters);
```


### Product Purchase

Use the following implementation of `customEvent` when the user buys one or more items.

```dart
String pageName = 'Purchase';
Map<String, String> parameters = {
  'OM.tid' : transactionID, 
  'OM.pp' : 'Product1 Code;Product2 Code', 
  'OM.pu' : 'Product1 Quantity;Product2 Quantity', 
  'OM.ppr' : 'Product1 Price*Product1 Quantity;Product2 Price*Product2 Quantity',
  'OM.exVisitorID' : userId
};
relatedDigitalPlugin.customEvent(pageName, parameters);
```


### Product Category Page View

When the user views a category list page, use the following implementation of `customEvent`.

```dart
String pageName = 'Category View';
Map<String, String> parameters = {
  'OM.clist': '12345',
};
relatedDigitalPlugin.customEvent(pageName, parameters);
```


### In App Search

If the mobile app has a search functionality available, use the following implementation of `customEvent`.

```dart
String pageName = 'In App Search';
Map<String, String> parameters = {
  'OM.OSS': searchKeyword,
  'OM.OSSR': searchResult.length,
};
relatedDigitalPlugin.customEvent(pageName, parameters);
```


### Banner Click

You can monitor banner click data using the following implementation of `customEvent`.

```dart
String pageName = 'Banner Click';
Map<String, String> parameters = {
  'OM.OSB': 'Banner Name/Banner Code',
};
relatedDigitalPlugin.customEvent(pageName, parameters);;
```


### Add To Favorites

When the user adds a product to their favorites, use the following implementation of `customEvent`.

```dart
String pageName = 'Add To Favorites';
Map<String, String> parameters = {
  'OM.pf' : productCode, 
  'OM.pfu' : '1',
};
relatedDigitalPlugin.customEvent(pageName, parameters);
```


### Remove from Favorites

When the user removes a product from their favorites, use the following implementation of `customEvent`.

```dart
String pageName = 'Add To Favorites';
Map<String, String> parameters = {
  'OM.pf' : productCode, 
  'OM.pfu' : '-1',
};
relatedDigitalPlugin.customEvent(pageName, parameters);
```

### Logout
To remove all the user related data from local storage, use the method below.

```dart
await relatedDigitalPlugin.logout();
```



## Targeting Actions


### In-App Messaging

**In-app messages** are notifications to your users when they are directly active in your mobile app. To enable **In-App Messaging** feature you need to set the value of `inAppNotificationsEnabled` parameter to `true` when calling `init` to initialize the SDK.

The existence of a relevant **in-app message** for an event controlled by after each `customEvent` call. You can create and customize your **in-app messages** on https://intelligence.relateddigital.com/#Target/TargetingAction/TAList page of RMC administration panel.

There are 9 types of **in-app messages**:

|               Pop-up - Image, Header, Text & Button              | Mini-icon&text                                                             | Full Screen-image                                                |
|:----------------------------------------------------------------:|----------------------------------------------------------------------------|------------------------------------------------------------------|
| ![full](https://github.com/relateddigital/relateddigital-flutter/blob/master/screenshots/inappnotification/full.png)                 | ![mini](https://github.com/relateddigital/relateddigital-flutter/blob/master/screenshots/inappnotification/mini.png)                           | ![full_image](https://github.com/relateddigital/relateddigital-flutter/blob/master/screenshots/inappnotification/full_image.png)     |
| Full Screen-image&button                                         | Pop-up - Image, Header, Text & Button                                      |                              Pop-up-Survey                       |
| ![image_button](https://github.com/relateddigital/relateddigital-flutter/blob/master/screenshots/inappnotification/image_button.png) | ![image_text_button](https://github.com/relateddigital/relateddigital-flutter/blob/master/screenshots/inappnotification/image_text_button.png) | ![smile_rating](https://github.com/relateddigital/relateddigital-flutter/blob/master/screenshots/inappnotification/smile_rating.png) |
| Pop-up - NPS with Text & Button                                  | Native Alert & Actionsheet                                                 |  NPS with numbers                                                   |
| ![nps](https://github.com/relateddigital/relateddigital-flutter/blob/master/screenshots/inappnotification/nps.png)                   | ![nps_with_numbers](https://github.com/relateddigital/relateddigital-flutter/blob/master/screenshots/inappnotification/alert.png)   | ![nps_with_numbers](https://github.com/relateddigital/relateddigital-flutter/blob/master/screenshots/inappnotification/nps_with_numbers.png) |

### Story
**iOS**

No special installation required. If you added `timerView.xib` from the `Pods` folder to `Copy Bundle Resources` for an older version, remove it.

**Android**

No special installation required

**Usage**

To add story view to your app, import `RDStoryView` and use as below:
```dart
import 'package:relateddigital_flutter/rd_story_view.dart';
...
...
RDStoryView(
	actionId: '975', // Story actionid created from panel
	relatedDigitalPlugin: widget.relatedDigitalPlugin,
	onItemClick: (Map<String, String> result) {
		print(result);
	},
	onRequestResult: (Map<String, String> result) {
		// isAvailable, height, width — fired after the campaign response
		print(result);
	}
)
```

### App-Banner

**iOS** **Android**

No special installation required

**Usage**

To add app banner view to your app, import `RDBannerView` and use as below:
```dart
import 'package:relateddigital_flutter/rd_banner_view.dart';
...
...
RDBannerView(
  key: null,
  relatedDigitalPlugin: widget.relatedDigitalPlugin,
  properties: {'key1': 'value1', 'key2': 'value2'},
  onItemClick: (Map<String, String> result) {
    print("onItemClick: $result");
  },
  onRequestResult: (Map<String, String> result) {
    print("onRequestResult: $result");
  },
)
```


### Geofencing

#### IOS
- Add the following keys to your **Info.plist** file:
```xml
<key>NSLocationAlwaysAndWhenInUseUsageDescription</key>
<string>We need access to your location for better user experience.</string>
<key>NSLocationWhenInUseUsageDescription</key>
<string>We need access to your location for better user experience.</string>
```
- Add `location` to **UIBackgroundModes** in your **Info.plist** file (also enable **Background fetch** and **Location updates** in Xcode's **Signing & Capabilities** tab):
```xml
<key>UIBackgroundModes</key>
<array>
    <string>fetch</string>
    <string>location</string>
    <string>remote-notification</string>
</array>
```
- When initializing the plugin, set **geofenceEnabled** to **true**. Also provide a number for **maxGeofenceCount** parameter (max. 20 supported):
```dart
var initRequest = RDInitRequestModel(
  // ...
  geofenceEnabled: true,
  maxGeofenceCount: 20,
);
```
- After initialization, request location permission from the user. See [Location Permission](#location-permission) section below.

#### Android
- Add below permissions in your **AndroidManifest.xml**
```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_BACKGROUND_LOCATION" />
```
- Add below service and receivers in your **AndroidManifest.xml**, within the `<application></application>` tags:
```xml
<service
    android:name="com.visilabs.gps.geofence.GeofenceTransitionsIntentService"
    android:enabled="true"
    android:permission="android.permission.BIND_JOB_SERVICE" />

<receiver android:name="com.visilabs.gps.geofence.VisilabsAlarm" android:exported="false"/>

<receiver
    android:name="com.visilabs.gps.geofence.GeofenceBroadcastReceiver"
    android:enabled="true"
    android:exported="false"/>
```
- After initialization, request location permission from the user. See [Location Permission](#location-permission) section below.


### Location Permission

Location permission must be requested **after** the SDK is initialized (i.e. after `relatedDigitalPlugin.init(...)` has completed) and **geofencing is enabled**. Calling it before initialization has no effect.

Use `requestLocationPermission` to show the system location permission dialog to the user. The SDK handles the permission flow automatically:

**iOS behavior:**
- If the user has not yet made a choice (`notDetermined`) → shows the *When In Use* permission dialog.
- If the user has already granted *When In Use* (`authorizedWhenInUse`) → shows the *Always Allow* upgrade dialog.
- If permission is already at *Always* or was permanently denied → no dialog is shown.

**Android behavior:**
- If `ACCESS_FINE_LOCATION` or `ACCESS_COARSE_LOCATION` is not granted → requests both permissions.
- If both are granted and the device runs Android 10 (Q) or higher → requests `ACCESS_BACKGROUND_LOCATION` (required for geofence triggers while the app is in the background).
- If all permissions are already granted → no dialog is shown.

After calling `requestLocationPermission`, the current permission status is automatically sent to Related Digital servers via `sendLocationPermission`.

```dart
// Call this after init() completes, for example in a button handler
// or after a brief delay to avoid showing the dialog immediately on app launch.
await relatedDigitalPlugin.requestLocationPermission();
```

> **Note:** On Android 10+, the system requires the user to grant foreground location permission **before** the background location dialog is shown. The SDK handles this in two separate steps automatically.

If you only want to report the current permission status to Related Digital servers without showing any dialog (e.g. on each app launch to keep the server state in sync), use `sendLocationPermission` instead:

```dart
await relatedDigitalPlugin.sendLocationPermission();
```

### Recommendation
Use **getRecommendations** method as below to retrieve product recommendations. This method takes mandatory **zoneId** and **productCode** parameters with optional **filters** parameter.
```dart
import 'package:relateddigital_flutter/recommendation_filter.dart';

Future<void> getRecommendations() async {
  String zoneId = '6';
  String productCode = '';

  // optional
  Map<String, Object> filter = {
    RDRecommendationFilter.attribute: RDRecommendationFilterAttribute.PRODUCTNAME,
    RDRecommendationFilter.filterType: RDRecommendationFilterType.like,
    RDRecommendationFilter.value: null
  };

  List filters = [
    filter
  ];

  // optional
  Map<String, String> properties = {
    'OM.cat':'84'
  };

  List result = await widget.relatedDigitalPlugin.getRecommendations(zoneId, productCode);
  // List result = await relatedDigitalPlugin.getRecommendations(zoneId, productCode, properties:properties, filters: filters);
  print(result.toString());
}
```

#### Recommendation Response

```json
{
    "recommendations": [
        {
            "attr1": "420494",
            "attr10": "",
            "attr2": "",
            "attr3": "",
            "attr4": "",
            "attr5": "",
            "attr6": "",
            "attr7": "",
            "attr8": "",
            "attr9": "",
            "brand": "Related Digital",
            "code": "1159092",
            "comment": 0,
            "cur": "TRY",
            "dcur": "TRY",
            "dest_url": "https://relateddigital.com/example-product?OM.zn=You%20Viewed-w60&OM.zpc=1159092",
            "discount": 0,
            "dprice": 5.25,
            "freeshipping": false,
            "img": "https://cdn.relateddigital.com/example.png",
            "price": 5.25,
            "qs": "OM.zn=You Viewed-w60&OM.zpc=1159092",
            "rating": 0,
            "samedayshipping": false,
            "title": "Titiz TP-115 Yeşil Ayakkabı",
            "variants2": [
                {
                    "color": "Gümüş Rengi",
                    "colors": [
                        {
                            "size": "STANDART",
                            "product_id": 12345,
                            "cart_id": "56789",
                            "stock": 123
                        }
                    ]
                }
            ]
        }
    ],
    "title": "Display You Viewed"
}
```

After clicking on each product, run the following function with the `qs` parameter. This parameter is included in the response returned from the `widget.relatedDigitalPlugin.getRecommendations` function.

```dart
widget.relatedDigitalPlugin.trackRecommendationClick(qs);
```


### App Tracking
*(Android Only)*
Use **sendTheListOfAppsInstalled** method to track installed apps on android.
```dart
await widget.relatedDigitalPlugin.sendTheListOfAppsInstalled();
```
Add one of the sections below to your **AndroidManifest.xml** in order to use this feature. 
   
*Option 1*
```xml
<manifest package="com.example.myApp">
    <queries>
        <package android:name="com.example.app1" />
        <package android:name="com.example.app2" />
    </queries>
</manifest>
```
*Option 2*
```xml
<uses-permission android:name="android.permission.QUERY_ALL_PACKAGES" 
tools:ignore="QueryAllPackagesPermission" />
```






























<!---

TODO:
initVisilabs

RelatedDigitalPlugin.java ve RelatedDigitalChannelHandler.swift içerisinde 
euromsg parametreleri boş geliyor ise initEuroMsg çağırılmasın
visilabs parametreleri boş geliyor ise initVisilabs çağırılmasın

ya da init metoduna bunlarla ilgili bool parametre ekleyelim.

FirebaseOperations.java ve HuaweiOperations.java altında eğer visilabs de kullanılıyor ise 
token için customEvent metodu çağırılabilir düşün?

login and signUp metodları SDK'ya eklenmeli

inAppNotificationsEnabled android için de kullanılır hale getirilebilir.

RelatedDigitalChannelHandler enableLog Visilabs için de kullanılmalı.

BU KEYİ EKLEMEYİNCE EUROMSG REQUESTLERİ GİTMİYOR
<key>NSAppTransportSecurity</key>
<dict>
    <key>NSAllowsArbitraryLoads</key>
    <true/>
</dict>



//TODO: app/build.gradle defaultConfig altına neden multiDexEnabled true gerekiyormuş?

//TODO: project/build.gradle lintOptions android { { disable 'InvalidPackage' } } gerekli mi?


## ANDROID

huawei kısmını da test et



minSdkVersion'ı 21 yapmak gerekiyor.


Geofence için de bir şeyler eklenmesi gerekiyor.







## IOS

Runner.xcworkspace aç
bütün targets için ios deployment target'ı 9.0'dan 10.0'a çıkar
bütün targets'lar için deployment info'yu 9.0'dan 10.0'a çıkar
Pods TARGETS Flutter Build Settings iOS Deployment Target'ları 8.0'dan 10.0'a çıkar

bütüb target'larda team olarak visilabs admin'i seç



example podfile # platform :ios, 9 u '10.0' a çektim.
2. satırdaki comment'i kaldır
example podfile son kısmı değiştirdim.




podfile ve podspec'leri düzelt.

<array>
    <string>fetch</string>
    <string>location</string>
    <string>remote-notification</string>
</array>







https://raw.githubusercontent.com/relateddigital/visilabs-ios/master/README.md ## Data Collection Vislabs yazıyor düzelt




-->