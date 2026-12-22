# Migrating to 0.9.0 (Swift Package Manager)

CocoaPods trunk has been read-only since 2 December 2026. New versions of VisilabsIOS and Euromsg can no longer be published there, so `relateddigital_flutter` 0.9.0 installs them with Swift Package Manager (SPM).

Your Dart code does not change. Android does not change.

## Do I have to migrate?

| Your app | What to do |
|--|--|
| Stays on 0.8.3 or older | Nothing. Versions already on CocoaPods trunk can still be installed, but you will not get new native iOS versions. |
| Moves to 0.9.0, without notification extensions | Steps 1, 2 and 5 |
| Moves to 0.9.0, with **NotificationService** or **NotificationContent** | All steps |
| Moves to 0.9.0 but must stay on CocoaPods for now | See [Staying on CocoaPods](#staying-on-cocoapods) |

## Steps

Commit your work first, so that you can go back.

### 1. Update Flutter and the plugin

Use Flutter 3.44 or later. SPM is on by default. For Flutter 3.41–3.43, or if you turned SPM off before, run:

```bash
flutter config --enable-swift-package-manager
```

Update `pubspec.yaml` and run `flutter pub get`:

```yaml
dependencies:
    relateddigital_flutter: ^0.9.0
```

### 2. Set the deployment target to iOS 15.0

In Xcode, set **iOS Deployment Target** to **15.0** or higher for the Runner project, Runner and every extension target. If you still have a `Podfile`, set `platform :ios, '15.0'` there too.

### 3. Remove the Related Digital pods

In `ios/Podfile`, remove:

- `pod 'Euromsg'` from the `NotificationService` and `NotificationContent` targets. If a target block is then empty, remove the block.
- any `pod 'VisilabsIOS'` line.

Then choose one:

- **Other plugins still need CocoaPods:** keep the `Podfile` and run `pod install` in `ios`. Flutter uses SPM for the plugins that support it and CocoaPods for the others.
- **Nothing else needs CocoaPods:** run `pod deintegrate` in `ios`, delete `Podfile` and `Podfile.lock`, remove the `Pods/Target Support Files` lines from `ios/Flutter/Debug.xcconfig` and `Release.xcconfig`, and remove `Pods.xcodeproj` from `Runner.xcworkspace`.

If you once added `timerView.xib`, `BannerView.xib` or `BannerCollectionViewCell.xib` from the `Pods` folder to **Runner > Build Phases > Copy Bundle Resources**, remove them. SPM bundles these files, and the old paths no longer exist.

### 4. Add Euromsg to the notification extensions

Extension targets do not get the plugin's packages automatically.

1. In Xcode, choose **File > Add Package Dependencies...**
2. Enter `https://github.com/relateddigital/euromessage-ios.git`
3. Choose **Up to Next Major Version** and enter `2.8.8`.
4. Add the **Euromsg** product to **NotificationService**. Do not add it to Runner.
5. If you use carousel notifications, open **NotificationContent > General > Frameworks and Libraries**, click **+** and add **Euromsg**.

If **NotificationService** also uses Firebase, replace `pod 'Firebase/Messaging'` in the same way: add the **FirebaseMessaging** product of `https://github.com/firebase/firebase-ios-sdk`, with the Firebase major version your `firebase_messaging` plugin uses.

The Swift code of the extensions does not change.

### 5. Build and check

```bash
flutter clean
flutter pub get
flutter build ios
```

Then check on a real device: a normal push, a push with an image, a carousel push, and one in-app message.

## Staying on CocoaPods

This is a temporary option. VisilabsIOS 4.5.8 is not on CocoaPods trunk, so `pod install` fails unless you point it to the Git tag. Turn SPM off with `flutter config --no-enable-swift-package-manager` and add this line to the `Runner` target in `ios/Podfile`:

```ruby
pod 'VisilabsIOS', :git => 'https://github.com/relateddigital/visilabs-ios.git', :tag => '4.5.8'
```

Then run `pod update VisilabsIOS Euromsg`. When a later plugin version needs a newer VisilabsIOS, change the tag to the version in the plugin's `relateddigital_flutter.podspec`.

## Common errors

| Error | Fix |
|--|--|
| `No such module 'Euromsg'` in an extension | Step 4 was not done for that target. |
| `requires minimum platform version 15.0` | Do step 2 for all targets, then run `flutter build ios --config-only`. |
| `CocoaPods could not find compatible versions for pod "VisilabsIOS"` | SPM is off. Turn it on (step 1) or see [Staying on CocoaPods](#staying-on-cocoapods). |
| `Pods/VisilabsIOS/...xib` not found | Remove the old XIB files (step 3). |
