# Flutter Navigation App — Mobile Computing

Aplikasi Flutter yang mengimplementasikan navigasi berbasis **SharedPreferences** sesuai diagram flow tugas Mobile Computing.

## Alur Navigasi

```
Splash Screen
     │
     ▼
Apakah pertama kali? (is_first_launch)
     │
 ┌───┴───┐
 Ya     Tidak
 │         │
 ▼         ▼
Onboarding  ──► Apakah sudah login? (is_logged_in)
                      │
                  ┌───┴───┐
                  Ya     Tidak
                  │         │
                  ▼         ▼
              Home Screen  Login Screen
```

## Struktur Folder

```
lib/
├── services/
│   └── prefs_service.dart     ← abstraksi SharedPreferences
├── pages/
│   ├── splash_screen.dart     ← logika pengecekan & navigasi
│   ├── onboarding_screen.dart ← muncul hanya saat pertama kali
│   ├── login_screen.dart      ← form login dengan validasi
│   └── home_screen.dart       ← halaman utama + logout
└── main.dart                  ← named routes & tema MD3
```

## SharedPreferences Keys

| Key | Tipe | Default | Keterangan |
|-----|------|---------|------------|
| `is_first_launch` | bool | true | true jika belum pernah buka app |
| `is_logged_in` | bool | false | true jika pengguna sudah login |

## Cara Menjalankan

```bash
flutter pub get
flutter run
```

## Teknologi

- Flutter 3.x + Dart 3.x
- `shared_preferences: ^2.2.2`
- Material Design 3 (`useMaterial3: true`)
- Named Routes (`Navigator.pushReplacementNamed`)
