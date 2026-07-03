import 'package:shared_preferences/shared_preferences.dart';

// Service ini mengelola semua operasi SharedPreferences
// sehingga kode di halaman tetap bersih dan mudah dibaca.
class PrefsService {
  static const String _keyFirstLaunch = 'is_first_launch';
  static const String _keyLoggedIn = 'is_logged_in';

  // Mengecek apakah aplikasi baru pertama kali dijalankan.
  // Jika key belum ada, dianggap pertama kali (true).
  static Future<bool> isFirstLaunch() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyFirstLaunch) ?? true;
  }

  // Menyimpan bahwa onboarding sudah selesai dilihat.
  // Setelah ini, is_first_launch akan bernilai false.
  static Future<void> setAlreadyLaunched() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyFirstLaunch, false);
  }

  // Mengecek apakah pengguna sudah login.
  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyLoggedIn) ?? false;
  }

  // Menyimpan status login pengguna.
  static Future<void> setLoggedIn(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyLoggedIn, value);
  }
}
