# 0.9.0 sürümüne geçiş

**Kısaca:** Dart kodunuz değişmiyor. Android'de çoğu projede sürümü yükseltmek yeterli. iOS'ta CocoaPods yerine Swift Package Manager (SPM) kullanılıyor, bu yüzden Xcode'da birkaç adım gerekiyor.

CocoaPods 2 Aralık 2026'dan beri yeni sürüm kabul etmiyor. Yeni iOS SDK'ları yalnızca SPM ile geliyor. Hemen geçemiyorsanız 0.8.3'te kalabilirsiniz, ama yeni native SDK sürümlerini almazsınız.

## Ne yapmalıyım?

| Uygulamanız | Yapılacaklar |
|--|--|
| Yalnızca Android | 1. adım |
| iOS, bildirim eklentisi (extension) yok | 1, 2, 3 ve 5. adımlar |
| iOS, `NotificationService` veya `NotificationContent` var | Tüm adımlar |

### 1. Flutter'ı ve paketi güncelleyin

- Flutter 3.44 veya üzerini kullanın. En düşük sürüm 3.41'dir.
- Flutter 3.41–3.43 kullanıyorsanız veya SPM'i daha önce kapattıysanız şunu çalıştırın:

```bash
flutter config --enable-swift-package-manager
```

- `pubspec.yaml` dosyasını güncelleyip `flutter pub get` çalıştırın:

```yaml
dependencies:
    relateddigital_flutter: ^0.9.0
```

- **Android:** Flutter 3.44 en az Gradle 8.7, Android Gradle Plugin 8.6 ve Kotlin 2.0 ister. Projeniz daha eskiyse derleme hatasında hangi dosyayı değiştireceğiniz yazar.

### 2. iOS sürümünü 15.0 yapın

Xcode'da Runner projesi, Runner ve tüm extension target'ları için **iOS Deployment Target** değerini **15.0** veya üzeri yapın. `Podfile` kalacaksa oradaki `platform :ios` satırını da `'15.0'` yapın.

### 3. Eski pod'ları kaldırın

`ios/Podfile` içinden `pod 'Euromsg'` ve `pod 'VisilabsIOS'` satırlarını silin.

- **CocoaPods kullanan başka paketiniz varsa:** `Podfile` kalsın, `ios` klasöründe `pod install` çalıştırın.
- **Yoksa:** CocoaPods'u projeden tamamen kaldırabilirsiniz. Adımlar [ayrıntılı rehberde](MIGRATION.md#3-remove-the-related-digital-pods).

`Pods` klasöründen **Copy Bundle Resources** bölümüne elle eklediğiniz `.xib` dosyaları varsa onları da kaldırın.

### 4. Euromsg'yi bildirim eklentilerine ekleyin

1. Xcode'da **File > Add Package Dependencies...** menüsünü açın.
2. `https://github.com/relateddigital/euromessage-ios.git` adresini girin.
3. **Up to Next Major Version** seçip `2.8.8` yazın.
4. **Euromsg**'yi **NotificationService** target'ına ekleyin. Runner'a eklemeyin.
5. Carousel bildirim kullanıyorsanız **NotificationContent > General > Frameworks and Libraries** bölümüne de **Euromsg** ekleyin.

`NotificationService` içinde Firebase de kullanıyorsanız **FirebaseMessaging** paketini de aynı şekilde ekleyin ([ayrıntı](MIGRATION.md#4-add-euromsg-to-the-notification-extensions)). Eklentilerdeki Swift kodunu değiştirmeniz gerekmez.

### 5. Derleyin ve deneyin

```bash
flutter clean
flutter pub get
flutter build ios
```

Gerçek cihazda normal, görselli ve carousel bildirimi ile bir uygulama içi mesajı deneyin. Hata alırsanız [sık görülen hatalara](MIGRATION.md#common-errors) bakın.

## Native SDK'larda ne değişti?

Karşılaştırma 0.8.3 sürümüne göredir. Bu değişiklikler paketle birlikte gelir, sizin ek bir şey yapmanız gerekmez.

| SDK | 0.8.3 | 0.9.0 |
|--|--|--|
| visilabs-ios | 4.5.6 | 4.5.9 |
| euromessage-ios | 2.7.2 | 2.8.8 |
| visilabs-android | 6.7.7 | 6.7.9 |
| euromessage-android | 0.9.998 | 0.10.003 |

**visilabs-ios**
- Çarkıfelek (Spin to Win) yenilendi.
- Bir mesajdaki butona tıklandıktan sonra ikinci pop-up gösterilebiliyor.
- Etkinliklere ilk kurulum / yeniden kurulum bilgisi eklendi (`OM.is_first_install`, `OM.is_reinstall`).

**euromessage-ios**
- SPM ile carousel bildirimler ve olası çökmeler için düzeltmeler yapıldı.
- Bildirim butonları, okundu işaretleme ve bildirim silme düzeltildi.

**visilabs-android**
- Çarkıfelek yenilendi ve ikinci pop-up desteği eklendi.
- Konum (geofence) kaynaklı uygulama donması (ANR) düzeltildi.
- İlk kurulum / yeniden kurulum bilgisi eklendi.
- `WAKE_LOCK` izni eklendi. Kullanıcıya izin sorulmaz.

**euromessage-android**
- Bildirim izni ekranındaki olası çökme düzeltildi.
- Cihaz kimliği artık ortak `Download/Euromessage` dosyasına yazılmıyor, uygulamanın kendi alanında tutuluyor. Eski dosya okunabiliyorsa mevcut kimlik korunur.
- Android 15 (API 35) ile derlendi.
