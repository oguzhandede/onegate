Aşağıya **OneGate mobil uygulamasının tamamı için ultra-detaylı, profesyonel, developer-friendly bir `DESIGN_SPEC.md`** dosyası hazırladım.
Bu dosya direkt GitHub reposuna koyabileceğin seviyede.
UI/UX, tema, component yapısı, layout grid, ikon seti, spacing, typography, dark/light davranışı, interaksiyon akışları… hepsi full detaylı.

---

# **DESIGN_SPEC.md**

**OneGate – Mobile App Design Specification**
**Version:** 1.0
**Author:** Ustam

---

# **1. Overview**

OneGate, tüm web tabanlı uygulamaları tek yerden yönetmek için geliştirilmiş minimal, hızlı, modern bir mobil uygulamadır. Uygulama tamamen Flutter ile geliştirilir ve tüm veri yönetimi cihaz içi kalıcı cache (Hive) üzerinden yapılır.
Amaç: Uygulama yükleme karmaşasını ortadan kaldırmak, kullanıcıya hafif ve hızlı bir “Tek Kapıdan Her Şeye Giriş” deneyimi sunmak.

---

# **2. Design Principles**

- **Minimalizm** → Gereksiz element yok, sade & akıcı
- **Tek Ekranda Odak** → Her sayfa 1 ana aksiyon içerir
- **Hız Algısı** → Animasyonlar kısa (180–220ms), UI hafif
- **Erişilebilirlik** → Large/Medium font toggle, yüksek kontrast
- **Uluslararasılaştırma** → Üç dil (TR, EN, DE) desteklenir
- **Tutarlılık** → Her ekran aynı grid, spacing ve typography kullanır
- **Kullanıcı Özgürlüğü** → Uygulama listesi tam özelleştirilebilir

---

# **3. Color Palette**

## **PRIMARIES** (Modern Gradient Scheme)

| Name      | Light Mode | Dark Mode | Usage                        |
| --------- | ---------- | --------- | ---------------------------- |
| Primary   | #7C3AED    | #9333EA   | Buttons, toggles, highlights |
| Secondary | #3B82F6    | #60A5FA   | Accent elements, links       |
| Tertiary  | #EC4899    | #F472B6   | Special accents, badges      |

## **NEUTRALS**

| Name           | Light   | Dark    | Usage            |
| -------------- | ------- | ------- | ---------------- |
| Background     | #F5F5F7 | #0F172A | Page backgrounds |
| Surface        | #FAFAFA | #1E293B | Cards, dialogs   |
| Text Primary   | #0F172A | #F1F5F9 | Titles           |
| Text Secondary | #475569 | #A1A9B8 | Subtitles        |

## **STATES**

| State   | Color   |
| ------- | ------- |
| Success | #22C55E |
| Warning | #F59E0B |
| Error   | #EF4444 |

---

# **4. Typography**

## **Font Family**

- **Poppins** (primary, modern, elegant)
- Weights: 300, 400, 500, 600, 700, 800
- Google Fonts: `google_fonts: ^6.1.0`

## **Mobile Scale**

| Type       | Size | Weight | Letter Spacing | Usage           |
| ---------- | ---- | ------ | -------------- | --------------- |
| Display XL | 34px | 700    | -0.5           | Hero headers    |
| Display L  | 28px | 700    | -0.3           | Page headers    |
| Display M  | 24px | 700    | -0.2           | Section headers |
| Headline M | 20px | 600    | 0              | Card titles     |
| Title L    | 18px | 600    | 0              | Subtitles       |
| Body L     | 16px | 400    | 0              | General text    |
| Body M     | 14px | 400    | 0              | Descriptions    |

# **5. App Layout Grid**

- **Padding:** 16px horizontal
- **Card Radius:** 20px (increased for modern look)
- **Card Elevation:** Light: 4 / Dark: 6
- **Card Shadow:** Soft with opacity 0.08 (Light) / 0.4 (Dark)
- **Button Radius:** 16px
- **Input Radius:** 16px
- **FAB Radius:** 20px
- **Grid Spacing:** 12px
- **Column Count:** 2 (App icons grid)
- **Bottom Nav Elevation:** 8
- **Card Elevation:** 4
- **Button Radius:** 12px
- **Grid Spacing:** 12px
- **Column Count:** 2 (App icons grid)

---

# **6. Components**

## **6.1 App Card**

```
+--------------------+
|   [ ICON ]         |
|   App Name         |
+--------------------+
```

- Radius: 16
- Background: Surface
- Elevation: 3
- Tap: → WebView açılır
- Long Press: → reorder mode

---

## **6.2 App Icon**

- Boyut: 48×48
- Radius: 12px
- Arka plan: Transparent
- Yükleme: Asset / Network

---

## **6.3 App Add Button**

Floating card:

```
[ + Yeni Uygulama ]
```

- Icon: +
- Primary color
- Modal açar

---

## **6.4 WebView Top Bar**

- Back button
- Title (domain veya App Name)
- Overflow menu (refresh, open in browser)

---

## **6.5 Language Selector**

3 dil:

- 🇹🇷 Türkçe
- 🇬🇧 English
- 🇩🇪 Deutsch

Component: 3-option segmented control.

---

## **6.6 Theme Switcher**

Toggle:

- Light
- Dark
- System

---

## **6.7 Bottom Navigation**

3 ana tab:

| Icon | Name      |
| ---- | --------- |
| 🏠   | Apps      |
| ⭐   | Favorites |
| ⚙️   | Settings  |

---

# **7. Screens**

---

## **7.1 Splash Screen**

- Logo ortada
- Hafif fade-in animasyon
- Süre: 800 ms
- Arkada primary gradient

---

## **7.2 Onboarding – Language Selection**

3 dil kartları

```
[ Türkçe ]
[ English ]
[ Deutsch ]
```

Alt text:
“Daha sonra ayarlardan değiştirebilirsin.”

---

## **7.3 Home – App Tree**

### **Header**

“Uygulamalar”

### **Grid**

- 2 kolon
- App cards
- En üstte: “Yeni Ekle” butonu

### **User Interactions**

- **Tap** → WebView aç
- **Long Press** → reorder mode
- **Swipe Left** → delete
- **Swipe Right** → favorite toggle

---

## **7.4 Add New App Modal**

Inputs:

- App Name
- App URL
- App Icon seçici
- Renk seçici (opsiyon)
- Kaydet butonu

Validations:

- URL format kontrolü
- Name boş olamaz

---

## **7.5 Favorites Screen**

- Sadece favorite == true
- Drag-drop sıralama
- Card üzerinde star işareti

---

## **7.6 Settings Page**

Sections:

**1) Tema**

- Light / Dark / System

**2) Dil**

- TR / EN / DE (segmented control)

**3) Veri Yönetimi**

- Cache size
- “Tüm ayarları sıfırla”

**4) Hakkında**

- Versiyon
- OneGateapp.com linki

---

# **8. Interaction & Animations**

- Tap → ripple effect
- Page transition → slide fade (250ms)
- Bottom nav → fade between pages
- Reorder → smooth elasticity (300ms)
- Modal opening → scale-in (90ms)

---

# **9. Dark Mode Behavior**

| Element    | Light   | Dark    |
| ---------- | ------- | ------- |
| Background | #F8FAFC | #111827 |
| Cards      | White   | #1E293B |
| Text       | #0F172A | #F1F5F9 |
| Icons      | #475569 | #CBD5E1 |

Gradient (Dark):

```
#4F46E5 → #A855F7
```

---

# **10. Multi-Language Copy**

## **TR**

- “Yeni Uygulama Ekle”
- “Favoriler”
- “Dil Ayarları”

## **EN**

- “Add New App”
- “Favorites”
- “Language Settings”

## **DE**

- “Neue App Hinzufügen”
- “Favoriten”
- “Spracheinstellungen”

Tüm metinler `/assets/lang/*.json` içinde tutulur.

---

# **11. Iconography**

- Tüm ikonlar **Lucide Icons** veya **Material Symbols**
- 24px boyut
- Stroke 2px
- Minimal line art

---

# **12. Branding**

### App Logo:

- Yuvarlak portal → "Gate"
- İçinde minimal "O"
- Modern Gradient:

  - #7C3AED → #EC4899 (Purple to Pink)

### Marketing Colors:

- Vibrant Purple — #7C3AED
- Sky Blue — #3B82F6
- Hot Pink — #EC4899
- Premium White — #F5F5F7

### Typography Brand:

- **Poppins** - Modern, clean, professional
- All-caps for emphasis
- Tracking: -0.02em for display text

---

# **13. UX Flows**

---

## Flow 1: Uygulama ekleme

```
Home
↓
Add New App Button
↓
Modal açılır
↓
Form doldur
↓
Kaydet
↓
App Tree yenilenir
```

---

## Flow 2: Favoriye alma

```
App Card Swipe Right
↓
Star yellow
↓
Favorites ekranına düşer
```

---

## Flow 3: Sıralama

```
Long press on app
↓
Reorder mode
↓
Drag & drop
↓
Order Hive’a kaydedilir
```

---

## Flow 4: Dil değiştirme

```
Settings
↓
Language (Uygulama Dili)
↓
Dialog açılır (🇹🇷 Türkçe / 🇬🇧 English / 🇩🇪 Deutsch)
↓
Dil seç
↓
context.setLocale() çağrılır
↓
Tüm UI anında çevrilir (hot reload)
```

## Flow 5: Tema değiştirme

```
Settings
↓
Tema dropdown
↓
Sistem / Açık / Koyu seç
↓
ThemeController.setTheme() çağrılır
↓
themeBox güncellenir
↓
MaterialApp rebuild (instant theme switch)
```

---

# **14. Tema & Dil Yönetimi (State Management)**

## Tema Sistemi

### ThemeController (Riverpod StateNotifier)

**Provider:**

```dart
final themeControllerProvider =
  StateNotifierProvider<ThemeController, ThemeMode>((ref) {
    return ThemeController();
  });
```

**Kullanım:**

```dart
// Settings Page - Dropdown
final currentTheme = ref.watch(themeControllerProvider);

DropdownButton<ThemeMode>(
  value: currentTheme,
  items: [
    DropdownMenuItem(value: ThemeMode.system, child: Text('theme_system'.tr())),
    DropdownMenuItem(value: ThemeMode.light, child: Text('theme_light'.tr())),
    DropdownMenuItem(value: ThemeMode.dark, child: Text('theme_dark'.tr())),
  ],
  onChanged: (mode) {
    ref.read(themeControllerProvider.notifier).setTheme(mode!);
  },
)
```

**Persistence:**

- Hive `themeBox` kullanılır
- Key: `theme_key`
- Values: `'system'`, `'light'`, `'dark'`
- Uygulama başlangıcında otomatik yüklenir

## Dil Sistemi

### EasyLocalization Integration

**Supported Locales:**

1. `Locale('tr', 'TR')` - Türkçe (Default)
2. `Locale('en', 'US')` - English
3. `Locale('de', 'DE')` - Deutsch

**Settings Page - Dil Seçimi:**

```dart
void _showLanguageDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text('select_language'.tr()),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: Text('🇹🇷', style: TextStyle(fontSize: 24)),
            title: Text('Türkçe'),
            onTap: () {
              context.setLocale(Locale('tr', 'TR'));
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: Text('🇬🇧', style: TextStyle(fontSize: 24)),
            title: Text('English'),
            onTap: () {
              context.setLocale(Locale('en', 'US'));
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: Text('🇩🇪', style: TextStyle(fontSize: 24)),
            title: Text('Deutsch'),
            onTap: () {
              context.setLocale(Locale('de', 'DE'));
              Navigator.pop(context);
            },
          ),
        ],
      ),
    ),
  );
}
```

**Translation Files:**

- `assets/lang/tr-TR.json` - Türkçe çeviriler
- `assets/lang/en-US.json` - İngilizce çeviriler
- `assets/lang/de-DE.json` - Almanca çeviriler

**Key Translation Keys:**

```json
{
  "theme": "Tema",
  "theme_system": "Sistem",
  "theme_light": "Açık",
  "theme_dark": "Koyu",
  "language": "Uygulama Dili",
  "language_turkish": "Türkçe",
  "language_english": "English",
  "language_german": "Deutsch",
  "select_language": "Dil Seçin",
  "data_cleared": "Tüm veriler temizlendi",
  "error": "Bir hata oluştu"
}
```

**Instant UI Update:**

- `context.setLocale()` çağrıldığında tüm `.tr()` işaretli text'ler anında güncellenir
- No app restart required
- Seçim Hive'da persist olur

---

# **15. Settings Page (Güncellenmiş Tasarım)**

## Layout

```
┌─────────────────────────┐
│ ⚙️ Ayarlar              │ AppBar
├─────────────────────────┤
│                         │
│ 🎨 GÖRÜNÜM              │ Section Header
│ ┌─────────────────────┐ │
│ │ 🎨 Tema             │ │
│ │    [Sistem ▼]       │ │ Dropdown (Active)
│ └─────────────────────┘ │
│                         │
│ 🌐 DİL                  │ Section Header
│ ┌─────────────────────┐ │
│ │ 🇹🇷 Uygulama Dili    │ │
│ │    Türkçe →         │ │ Tap to Dialog (Active)
│ └─────────────────────┘ │
│                         │
│ 🗃️ VERİ                 │ Section Header
│ ┌─────────────────────┐ │
│ │ 🗑️ Tüm Verileri     │ │
│ │    Temizle          │ │ Dangerous Action (Red)
│ └─────────────────────┘ │
│                         │
│ ℹ️ HAKKINDA              │ Section Header
│ ┌─────────────────────┐ │
│ │ 📄 Lisanslar        │ │
│ │ 📦 Versiyon: 1.0.0  │ │
│ └─────────────────────┘ │
└─────────────────────────┘
```

## Interaction States

### Tema Dropdown

- **Idle**: Mevcut tema gösterilir (Sistem/Açık/Koyu)
- **Expanded**: 3 seçenek dropdown olarak açılır
- **Selection**: Seçim yapılır → Instant UI update

### Dil Tile

- **Tap**: Language selection dialog açılır
- **Subtitle**: Mevcut dil gösterilir (Türkçe/English/Deutsch)
- **Dialog Selection**: Seçim → Instant translation

### Veri Temizleme

- **Tap**: Confirmation dialog
- **Dialog**: "Tüm uygulamalar, favoriler ve ayarlar silinecek. Emin misiniz?"
- **Confirm**: `StorageService().clearAll()` + `LocalDataSource().clearAll()`
- **Success**: SnackBar "Tüm veriler temizlendi"

---

# **16. Asset Yönetimi**

```
assets/
 ├─ icons/
 ├─ lang/
 ├─ logos/
 └─ mockups/
```

---

# **15. Örnek UI Wireframe**

### Home (App Tree)

```
 --------------------------------------
| Uygulamalar                          |
|                                      |
| [ + Yeni Ekle ]  [ Instagram ]       |
| [ YouTube ]       [ Trendyol ]       |
| [ TikTok ]        [ Amazon ]         |
 --------------------------------------
```

### Favorites

```
[★ Instagram]
[★ YouTube]
Drag → sırayı değiştir
```

### Settings

```
Tema
• Light
• Dark
• System

Dil
• TR
• EN
• DE
```

---

# **16. Conclusion**

OneGate tasarım sistemi:

- Minimal
- Modern
- Yüksek performans
- Çoklu dil
- Değişmeyen kalıcı cache
- Esnek uygulama ağacı
- Favori & sıralama özelliği
- Temiz ve net kullanıcı deneyimi

Bu dosya uygulamanın tüm UI/UX temelini oluşturur.
İleri aşamada istersen **UI kit**, **Figma taslakları**, **component library**, **tam Flutter kod iskeleti** de hazırlayabilirim.
