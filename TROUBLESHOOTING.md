# OneGate - Troubleshooting Guide

Bu dokümanda OneGate projesinde karşılaşabileceğiniz yaygın sorunlar ve çözümleri bulabilirsiniz.

---

## 🔴 Kritik Sorunlar

### 1. Java 17 Gerekliliği

#### Hata Mesajı
```
Android Gradle plugin requires Java 17 to run. You are currently using Java 11.
Your current JDK is located in C:\Program Files\Java\jdk-11
```

#### Sebep
Android Gradle Plugin 8.0+ versiyonları Java 17 gerektirir.

#### Çözüm

**Adım 1: Java 17 Kur**

- **Windows**: [Oracle JDK 17](https://www.oracle.com/java/technologies/javase/jdk17-archive-downloads.html) veya [Adoptium OpenJDK 17](https://adoptium.net/)
- **macOS**: 
  ```bash
  brew install openjdk@17
  ```
- **Linux (Ubuntu/Debian)**:
  ```bash
  sudo apt update
  sudo apt install openjdk-17-jdk
  ```

**Adım 2: JAVA_HOME Ayarla**

**Windows**:
```powershell
# PowerShell (Admin olarak çalıştır)
setx JAVA_HOME "C:\Program Files\Java\jdk-17" /M
setx PATH "%PATH%;%JAVA_HOME%\bin" /M
```

**macOS/Linux**:
```bash
# ~/.bashrc, ~/.zshrc veya ~/.bash_profile
export JAVA_HOME=/Library/Java/JavaVirtualMachines/jdk-17.jdk/Contents/Home
export PATH=$JAVA_HOME/bin:$PATH

# Değişiklikleri uygula
source ~/.zshrc  # veya ~/.bashrc
```

**Adım 3: gradle.properties Güncelle**

`android/gradle.properties` dosyasını düzenle:

```properties
# Java 17 yolu ekle
org.gradle.java.home=C:\\Program Files\\Java\\jdk-17
```

**Adım 4: Doğrula**

```bash
java -version
# Çıktı: java version "17.0.x" ...

# Gradle'ın kullandığı Java versiyonunu kontrol et
cd android
./gradlew -version
```

**Adım 5: Projeyi Temizle ve Rebuild**

```bash
flutter clean
cd android
./gradlew clean
cd ..
flutter pub get
flutter run
```

---

### 2. Flutter PATH Hatası

#### Hata Mesajı
```
'flutter' is not recognized as an internal or external command
```

#### Çözüm

1. Flutter SDK indirin: https://flutter.dev/docs/get-started/install
2. PATH environment variable'a ekleyin
3. Doğrulayın: `flutter doctor`

---

### 3. Gradle Build Hatası

#### Hata Mesajı
```
Execution failed for task ':app:processDebugManifest'
```

#### Çözüm

```bash
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
flutter run
```

---

## ⚠️ Yaygın Sorunlar

### 4. Dependency Resolution Hatası

#### Hata
```
Because onegate depends on package_name which doesn't exist...
```

#### Çözüm

```bash
flutter clean
flutter pub cache repair
flutter pub get
```

---

### 5. Hive Box Already Open

#### Hata
```
HiveError: Box is already open.
```

#### Çözüm

1. Hot restart yapın (R tuşu)
2. Uygulamayı tamamen kapatıp yeniden başlatın
3. Eğer devam ederse:
   ```bash
   flutter clean
   # Uygulamayı cihazdan uninstall edin
   flutter run
   ```

---

### 6. Test Çalıştırma Hatası

#### Hata
```
No tests found.
```

#### Çözüm

```bash
# Test dosyalarını kontrol et
flutter test --verbose

# veya
flutter test --no-pub
```

---

### 7. WebView Yüklenmiyor

#### Sorun
WebView açılıyor ama sayfa yüklenmiyor.

#### Kontroller

1. **URL Validation**: URL'nin doğru formatında olduğundan emin olun
   - ✅ `https://example.com`
   - ❌ `example.com`

2. **Internet Bağlantısı**: Cihazın internete bağlı olduğundan emin olun

3. **WebView Permissions**: AndroidManifest.xml'de internet permission olduğundan emin olun
   ```xml
   <uses-permission android:name="android.permission.INTERNET"/>
   ```

---

### 8. Build Çok Yavaş

#### Optimizasyonlar

**gradle.properties**:
```properties
org.gradle.jvmargs=-Xmx4G -XX:MaxMetaspaceSize=2G
org.gradle.parallel=true
org.gradle.caching=true
org.gradle.configureondemand=true
```

**Android Studio**:
- File → Settings → Build → Gradle → Offline work ✓

---

### 9. Hot Reload Çalışmıyor

#### Sebep
Stateful widget state'i düzgün yönetilmiyor.

#### Çözüm

1. Hot Restart yapın (Shift + R)
2. `const` constructor'ları doğru kullandığınızdan emin olun
3. Build metodunda logic yok, sadece UI olmalı

---

### 10. Riverpod State Güncellenmiyor

#### Sebep
Provider doğru consume edilmiyor.

#### Kontroller

1. `ConsumerWidget` veya `ConsumerStatefulWidget` kullanıyorsunuz
2. `ref.watch()` ile provider'ı dinliyorsunuz
3. `ref.read()` sadece event handler'larda kullanıyorsunuz

**Yanlış**:
```dart
class MyWidget extends StatelessWidget {
  Widget build(BuildContext context) {
    final apps = ref.watch(appsProvider); // ERROR: ref yok
  }
}
```

**Doğru**:
```dart
class MyWidget extends ConsumerWidget {
  Widget build(BuildContext context, WidgetRef ref) {
    final apps = ref.watch(appsProvider); // ✓
  }
}
```

---

## 🛠️ Debugging Araçları

### Flutter DevTools

```bash
flutter pub global activate devtools
flutter pub global run devtools
```

**Özellikler**:
- Performance profiler
- Memory profiler
- Network inspector
- Widget inspector

### Logging

Projede `LoggerService` kullanıyoruz:

```dart
final logger = LoggerService();

logger.debug('Debug mesajı', tag: 'FEATURE');
logger.info('Info mesajı');
logger.warning('Uyarı');
logger.error('Hata', error: e, stackTrace: stack);
```

**Logları görmek**:
```bash
flutter logs
# veya Android Studio'da Logcat
```

---

## 📞 Ek Yardım

Bu dokümanda çözümünü bulamadığınız bir sorun mu var?

1. **GitHub Issues**: [Issue açın](https://github.com/yourusername/onegate/issues/new?template=bug_report.md)
2. **Flutter Doctor**: `flutter doctor -v` çıktısını paylaşın
3. **Loglar**: Hata loglarını ekleyin

---

## 🔗 Faydalı Linkler

- [Flutter Documentation](https://flutter.dev/docs)
- [Riverpod Documentation](https://riverpod.dev/)
- [Hive Documentation](https://docs.hivedb.dev/)
- [Android Gradle Plugin Release Notes](https://developer.android.com/build/releases/gradle-plugin)
