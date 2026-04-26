# 🛡️ PokeDB - Modern Pokemon Directory

**PokeDB** adalah aplikasi direktori Pokémon yang dibangun dengan fokus pada performa tinggi, animasi yang halus, dan implementasi fitur modern seperti Deep Linking. Project ini merupakan demonstrasi dari penerapan standar industri dalam pengembangan aplikasi Flutter.

---

## 🛠️ Tech Stack

Aplikasi ini memanfaatkan ekosistem Flutter terbaru untuk memastikan aplikasi yang responsif dan mudah dikelola:

* **State Management:** `flutter_riverpod` - Menggunakan pendekatan fungsional dan reaktif untuk manajemen state yang *testable*.
* **Routing:** `go_router` - Menangani navigasi deklaratif dan parsing URL untuk fitur Deep Linking.
* **Networking:** `dio` - Library HTTP client yang powerful untuk menangani request ke PokeAPI dengan interceptor.
* **Utilities:** * `share_plus`: Untuk fitur berbagi informasi Pokémon.
    * `google_fonts`: Integrasi tipografi Montserrat untuk visual yang modern.

---

## 🏗️ Arsitektur (Clean Architecture)

Project ini mengikuti prinsip **Clean Architecture** untuk memisahkan tanggung jawab (Separation of Concerns) ke dalam beberapa lapisan:

1.  **Data Layer:** Implementasi Repository, Data Sources (Remote API & Local Database), dan Mappers.
2.  **Domain Layer:** Entities (Objek bisnis utama) dan Repository Interfaces (Kontrak data).
3.  **Presentation Layer:** UI Widgets, Pages, State Providers (Riverpod), dan Navigation Logic (GoRouter).

---

## 🚀 Cara Menjalankan Project

Ikuti langkah-langkah berikut untuk menjalankan project di mesin lokal kamu:

### 1. Prasyarat
* Flutter SDK (Versi terbaru disarankan).
* Android Studio / Xcode (Untuk Emulator/Simulator).

### 2. Instalasi
Clone repositori dan masuk ke direktori project:
```bash
git clone [https://github.com/username/poke_db.git](https://github.com/username/poke_db.git)
cd poke_db
```
Install semua dependensi:
```bash
flutter pub get
```
Untuk melakukan test deeplink, gunakan perintah berikut:

**Android**
```bash
adb shell am start -a android.intent.action.VIEW -d "[https://pokedb.app/pokemon/25](https://pokedb.app/pokemon/25)" com.example.poke_db
```  
**iOS**
```bash
xcrun simctl openurl booted [https://pokedb.app/pokemon/25](https://pokedb.app/pokemon/25)
```

👨‍💻 Author  
**Luthfi Firmansyah Soehadak**