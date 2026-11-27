# Liik Mobile

Liik mobil uygulaması.

## Apple sürüm hazırlığı

Sürümün tek kaynağı `pubspec.yaml` içindeki `version` alanıdır.
`2.0.3+4`, Apple'da Version **2.0.3**, Build **4** anlamına gelir.
Build sayacı Liik'e aittir; Bağla'nın build numaraları kullanılmaz.
Yeni bir yükleme için pubspec sürümünü/build değerini açıkça artırın.

```sh
sh scripts/build_ios_release.sh
```

Komut yerel Xcode arşivi ve App Store Connect için IPA üretir; yükleme yapmaz.
Xcode sürüm/build alanlarını veya Flutter `--build-name`/`--build-number` argümanlarını
ayrıca değiştirmeyin. Üretilmiş `ios/Flutter/Generated.xcconfig` dosyasını elle düzenlemeyin.
Xcode her derlemede Flutter ve Xcode sürüm ayarlarını pubspec ile karşılaştırır;
eski önbellek veya farklı uygulama kimliği varsa derlemeyi durdurur.

Xcode'da doğrudan Archive kullanmadan önce ayarları yenileyin:

```sh
flutter build ios --config-only --release --no-codesign
```

Dağıtımda `ios/ExportOptions.plist` kullanılır. `manageAppVersionAndBuildNumber=false`
olduğu için Apple dağıtım araçları seçilen build numarasını otomatik değiştirmez.
Xcode Organizer üzerinden dağıtırken de otomatik sürüm/build yönetimini kapalı tutun.
Release betiği hem arşivin hem IPA içindeki uygulamanın Info.plist sürüm/build
değerlerini ve Liik bundle kimliğini otomatik doğrular; uyuşmazlıkta hata verir.

Sürüm korumasının regresyon testleri: `python3 scripts/test_ios_version.py`.

Bu alan Android'in `versionCode` değerini de etkiler. Google Play'de yayımlanmış
versionCode varsa Android dağıtımında mağazanın artan kod şartını ayrıca koruyun;
iOS için seçilen 4 değerini yayımlanmış daha yüksek bir Android kodunun yerine yüklemeyin.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
