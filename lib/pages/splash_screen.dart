import 'package:flutter/material.dart';
import '../services/prefs_service.dart';

// Splash Screen adalah halaman pertama yang selalu muncul.
// Di sini logika pengecekan SharedPreferences dijalankan,
// lalu pengguna diarahkan ke halaman yang tepat.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Jalankan pengecekan setelah frame pertama selesai dirender
    _checkAndNavigate();
  }

  // Fungsi utama yang menentukan halaman tujuan
  // sesuai diagram flow di tugas
  Future<void> _checkAndNavigate() async {
    // Simulasi loading (misalnya load config, dll)
    await Future.delayed(const Duration(seconds: 2));

    // Baca kedua nilai dari SharedPreferences
    final bool firstLaunch = await PrefsService.isFirstLaunch();
    final bool loggedIn = await PrefsService.isLoggedIn();

    // Pastikan widget masih ada sebelum navigasi
    if (!mounted) return;

    if (firstLaunch) {
      // Pertama kali buka → ke Onboarding
      Navigator.pushReplacementNamed(context, '/onboarding');
    } else if (loggedIn) {
      // Sudah pernah buka + sudah login → ke Home
      Navigator.pushReplacementNamed(context, '/home');
    } else {
      // Sudah pernah buka tapi belum login → ke Login
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: colorScheme.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo / ikon aplikasi
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: colorScheme.onPrimary,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Icon(
                Icons.school_rounded,
                size: 56,
                color: colorScheme.primary,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Student App',
              style: textTheme.headlineMedium?.copyWith(
                color: colorScheme.onPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Mobile Computing',
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onPrimary.withValues(alpha: 0.8),
              ),
            ),
            const SizedBox(height: 48),
            CircularProgressIndicator(
              color: colorScheme.onPrimary,
              strokeWidth: 2,
            ),
          ],
        ),
      ),
    );
  }
}
