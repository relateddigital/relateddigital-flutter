# relateddigital_flutter_example

Demonstrates how to use the relateddigital_flutter plugin. The iOS app uses Swift Package Manager only; there is no Podfile.

## Run the example

1. Clone the repository into a folder named exactly `relateddigital_flutter` (with an underscore). With any other name, Xcode cannot resolve the local plugin package and shows `unable to override package 'relateddigital_flutter'`.

```bash
git clone https://github.com/relateddigital/relateddigital-flutter.git relateddigital_flutter
```

2. Use Flutter 3.44.8 (`fvm use`).

3. Add your Firebase files. They are not in the repository:
   - `example/ios/Runner/GoogleService-Info.plist`
   - `example/android/app/google-services.json`

4. In `example`, run `flutter run`.
