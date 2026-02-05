# OneGate Flutter Project

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.24.0+-02569B?logo=flutter" alt="Flutter">
  <img src="https://img.shields.io/badge/License-MIT-green.svg" alt="License">
  <img src="https://img.shields.io/badge/PRs-welcome-brightgreen.svg" alt="PRs Welcome">
  <img src="https://img.shields.io/badge/Platform-Android%20%7C%20iOS-blue" alt="Platform">
</p>

**OneGate** - Your All-in-One App Gateway 🚀

> A modern Flutter application to manage and access all your web applications from one place.

Modern bir Flutter uygulaması ile tüm web uygulamalarınızı tek yerden yönetin ve erişin.

---

## 📱 Proje Hakkında

OneGate, kullanıcıların farklı web uygulamalarını tek bir yerden organize etmelerini ve hızlı erişim sağlamalarını amaçlayan minimalist, hızlı ve kullanıcı dostu bir mobil uygulamadır.

### 🎯 Temel Hedefler
- ✅ Offline-first architecture (internet olmadan çalışır)
- ✅ Modern, premium UI/UX
- ✅ Hafif ve performanslı
- ✅ Çoklu dil desteği
- ✅ Güvenli ve gizlilik odaklı (veriler cihazda kalır)

---

## 🏗️ Mimari

Proje **Clean Architecture** ve **Modular** yapı prensiplerine göre tasarlanmıştır:

```
lib/
├─ core/                 # Çapraz kullanılan altyapı
│  ├─ constants/         # Sabitler
│  ├─ theme/            # Tema yapılandırması
│  ├─ storage/          # Hive storage servisi
│  ├─ services/         # Logger, error handler
│  ├─ error/            # Custom exceptions
│  ├─ utils/            # Validators, helpers
│  └─ router/           # Navigasyon
│
├─ data/                # Veri katmanı
│  ├─ models/           # Veri modelleri (AppItem)
│  ├─ repositories/     # Repository pattern
│  └─ datasources/      # Veri kaynakları (Hive)
│
├─ features/            # Özellik modülleri
│  ├─ splash/          # Splash ekranı
│  ├─ onboarding/      # İlk kullanım
│  ├─ home/            # Ana sayfa
│  ├─ app_tree/        # Uygulama listesi
│  ├─ favorites/       # Favoriler
│  └─ settings/        # Ayarlar
│
├─ services/           # Servisler
│  └─ webview/        # WebView servisi
│
└─ main.dart          # Uygulama giriş noktası
```

---

## ✨ Özellikler

### Temel Özellikler
- ✅ **Offline Cache**: Veriler kalıcı olarak saklanır (Hive)
- ✅ **Dark/Light Tema**: Sistem temasına uyum + manuel seçim
- ✅ **3 Dil Desteği**: 🇹🇷 Türkçe, 🇬🇧 İngilizce, 🇩🇪 Almanca
- ✅ **Dinamik Uygulama Ağacı**: İstediğiniz web uygulamasını ekleyin
- ✅ **Favoriler**: Favori uygulamaları kolayca yönetin
- ✅ **Sıralama**: Drag & drop ile uygulama sırası düzenleme
- ✅ **Arama**: Uygulamaları hızlıca bulun
- ✅ **Düzenleme**: App adı, URL, ikon değiştirme
- ✅ **WebView**: Çerezleri ve oturumları koruyan WebView

### Teknik Özellikler
- 🔐 **Error Handling**: Kapsamlı hata yönetimi
- 📊 **Logging**: Centralized logging servisi
- ✅ **Validation**: Gelişmiş input validasyonu
- 🧪 **Tests**: Unit test coverage
- 🔄 **CI/CD**: GitHub Actions workflow

---

## 📦 Kullanılan Paketler

### Core Packages
- **flutter_riverpod** `^2.4.9` - State management
- **hive** `^2.2.3` & **hive_flutter** `^1.1.0` - Local storage
- **flutter_inappwebview** `^6.0.0` - WebView
- **easy_localization** `^3.0.3` - Çoklu dil desteği

### UI Packages
- **google_fonts** `^6.1.0` - Custom fonts (Poppins)

### Utilities
- **uuid** `^4.2.1` - Benzersiz ID oluşturma
- **path_provider** `^2.1.1` - File system paths

---

## 🚀 Kurulum

### Gereksinimler
- Flutter SDK 3.0.0+
- Dart 3.0.0+
- **Java 17** (Android build için gerekli)
- Android Studio / VS Code
- Git

### 1. Repoyu Klonlayın

```bash
git clone https://github.com/oguzhandede/onegate.git
cd onegate
```

### 2. Bağımlılıkları Yükleyin

```bash
flutter pub get
```

### 3. Uygulamayı Çalıştırın

```bash
# Debug mode
flutter run

# Release mode
flutter run --release
```

---

## 🧪 Testing

```bash
# Tüm testleri çalıştır
flutter test

# Coverage ile testleri çalıştır
flutter test --coverage

# Sadece belirli bir test
flutter test test/data/models/app_item_test.dart
```

---

## 📱 Platform Desteği

| Platform | Durum |
|----------|-------|
| Android  | ✅ Destekleniyor |
| iOS      | ✅ Destekleniyor |
| Web      | ⚠️ Kısıtlı (WebView limitleri) |
| Windows  | 🚧 Planlı |
| macOS    | 🚧 Planlı |
| Linux    | 🚧 Planlı |

---

## 🎨 Tema Sistemi

### Light Theme
- Primary: `#6366F1` (Indigo)
- Background: `#FFFFFF`
- Text: `#1F2937`

### Dark Theme
- Primary: `#818CF8` (Light Indigo)
- Background: `#111827`
- Text: `#F9FAFB`

Tema ayarları: **Sistem** / **Açık** / **Koyu** olarak seçilebilir.

---

## 🗂️ Veri Yapısı

### AppItem Model

```dart
{
  id: String,              // UUID
  name: String,            // App adı
  url: String,             // Web URL
  icon: String,            // Emoji icon
  order: int,              // Sıralama
  isFavorite: bool,        // Favori durumu
  categories: List<String>, // Kategoriler
  colorValue: int?,        // Renk (opsiyonel)
  createdAt: DateTime,     // Oluşturulma
  updatedAt: DateTime?     // Güncellenme
}
```

---

## 🔧 Geliştirme

### Yeni Feature Eklemek

1. `lib/features/` altında yeni klasör oluştur
2. `pages/`, `widgets/`, `controllers/` alt klasörlerini ekle
3. Controller'ı Riverpod provider olarak tanımla
4. Route'u `app_router.dart`'a ekle

### Yeni Dil Eklemek

1. `assets/lang/` altına yeni JSON dosyası ekle (örn: `fr-FR.json`)
2. `main.dart`'ta `supportedLocales` listesine ekle
3. Settings sayfasına dil seçeneği ekle

### Test Yazmak

```dart
// test/data/models/my_model_test.dart
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('MyModel Tests', () {
    test('should create model correctly', () {
      // Test implementation
    });
  });
}
```

---

## 📝 Yapılacaklar (Roadmap)

### v1.1 (Yakında)
- [ ] Uygulama kategorileri sistemi
- [ ] Export/Import data (JSON)
- [ ] Cloud sync (Firebase/Supabase)
- [ ] Onboarding flow

### v1.2 (Gelecek)
- [ ] Widgets (Home screen shortcuts)
- [ ] App kullanım istatistikleri
- [ ] Biometric lock (parmak izi)
- [ ] Grid/List view toggle

### v2.0 (Uzun Vadeli)
- [ ] Desktop desteği (Windows/macOS/Linux)
- [ ] Web platform optimizasyonu
- [ ] Cloud backup
- [ ] Multi-device sync

Detaylı task listesi için: [GitHub Issues](https://github.com/oguzhandede/onegate/issues)

---

## 🤝 Katkıda Bulunma

Katkılarınızı bekliyoruz! Lütfen [CONTRIBUTING.md](CONTRIBUTING.md) dosyasını okuyun.

1. Fork yapın
2. Feature branch oluşturun (`git checkout -b feature/amazing-feature`)
3. Değişikliklerinizi commit edin (`git commit -m 'feat: add amazing feature'`)
4. Branch'inizi push edin (`git push origin feature/amazing-feature`)
5. Pull Request açın

---

## 📄 Lisans

Bu proje MIT Lisansı altında lisanslanmıştır - detaylar için [LICENSE](LICENSE) dosyasına bakın.

---

## 👨‍💻 Geliştirici

**Oğuzhan Dede**

[![GitHub](https://img.shields.io/badge/GitHub-oguzhandede-181717?logo=github)](https://github.com/oguzhandede)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-oguzdede-0A66C2?logo=linkedin)](https://www.linkedin.com/in/oguzdede/)
[![Email](https://img.shields.io/badge/Email-moguzhandede%40gmail.com-EA4335?logo=gmail)](mailto:moguzhandede@gmail.com)

---

## 📞 Destek

- 🐛 Bug bulduysanız: [Issue açın](https://github.com/oguzhandede/onegate/issues/new?template=bug_report.md)
- 💡 Öneriniz var mı: [Feature Request](https://github.com/oguzhandede/onegate/issues/new?template=feature_request.md)
- 🔒 Güvenlik: [SECURITY.md](SECURITY.md)
- 📜 Davranış Kuralları: [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md)
- 📖 Dokümantasyon: [DESIGN_SPEC.md](DESIGN_SPEC.md)

---

**⭐ Beğendiyseniz yıldız vermeyi unutmayın!**

