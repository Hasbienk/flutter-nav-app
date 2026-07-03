import 'package:flutter/material.dart';
import '../services/prefs_service.dart';

// Home Screen adalah halaman utama yang hanya bisa diakses
// jika pengguna sudah login (is_logged_in == true).
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Fungsi logout: hapus status login, kembali ke Login Screen
  Future<void> _logout(BuildContext context) async {
    // Tampilkan konfirmasi sebelum logout
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Konfirmasi Logout'),
        content: const Text('Apakah kamu yakin ingin keluar?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Keluar'),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    // Simpan is_logged_in = false ke SharedPreferences
    await PrefsService.setLoggedIn(false);

    if (!context.mounted) return;

    // Hapus seluruh stack navigasi, langsung ke Login
    Navigator.pushReplacementNamed(context, '/login');
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text('Home', style: textTheme.titleLarge),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            tooltip: 'Logout',
            onPressed: () => _logout(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),

            // Greeting card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.waving_hand_rounded,
                    size: 32,
                    color: colorScheme.onPrimaryContainer,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Selamat Datang!',
                    style: textTheme.headlineSmall?.copyWith(
                      color: colorScheme.onPrimaryContainer,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Kamu berhasil masuk ke aplikasi.',
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onPrimaryContainer,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            Text(
              'Status SharedPreferences',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            // Info card: is_first_launch
            _InfoCard(
              icon: Icons.flag_rounded,
              label: 'is_first_launch',
              value: 'false',
              desc: 'Onboarding sudah selesai ditampilkan.',
              colorScheme: colorScheme,
              textTheme: textTheme,
            ),
            const SizedBox(height: 12),

            // Info card: is_logged_in
            _InfoCard(
              icon: Icons.check_circle_rounded,
              label: 'is_logged_in',
              value: 'true',
              desc: 'Pengguna sedang dalam sesi aktif.',
              colorScheme: colorScheme,
              textTheme: textTheme,
            ),

            const SizedBox(height: 32),

            Text(
              'Alur Navigasi',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            // Penjelasan alur
            _FlowCard(
              step: '1',
              title: 'Splash Screen',
              desc: 'Baca SharedPreferences → tentukan tujuan navigasi.',
              colorScheme: colorScheme,
              textTheme: textTheme,
            ),
            _FlowCard(
              step: '2',
              title: 'Onboarding (jika pertama kali)',
              desc: 'Hanya muncul sekali. Simpan is_first_launch = false.',
              colorScheme: colorScheme,
              textTheme: textTheme,
            ),
            _FlowCard(
              step: '3',
              title: 'Login (jika belum login)',
              desc: 'Validasi form → simpan is_logged_in = true → Home.',
              colorScheme: colorScheme,
              textTheme: textTheme,
            ),
            _FlowCard(
              step: '4',
              title: 'Home (sudah login)',
              desc: 'Halaman utama. Logout → is_logged_in = false → Login.',
              colorScheme: colorScheme,
              textTheme: textTheme,
              isLast: true,
            ),
          ],
        ),
      ),
    );
  }
}

// Widget kartu informasi SharedPreferences
class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final String desc;
  final ColorScheme colorScheme;
  final TextTheme textTheme;

  const _InfoCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.desc,
    required this.colorScheme,
    required this.textTheme,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        border: Border.all(color: colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: colorScheme.primary, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      label,
                      style: textTheme.labelMedium?.copyWith(
                        fontFamily: 'monospace',
                        color: colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        value,
                        style: textTheme.labelSmall?.copyWith(
                          color: colorScheme.onPrimaryContainer,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  desc,
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Widget langkah alur navigasi
class _FlowCard extends StatelessWidget {
  final String step;
  final String title;
  final String desc;
  final ColorScheme colorScheme;
  final TextTheme textTheme;
  final bool isLast;

  const _FlowCard({
    required this.step,
    required this.title,
    required this.desc,
    required this.colorScheme,
    required this.textTheme,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            CircleAvatar(
              radius: 14,
              backgroundColor: colorScheme.primary,
              child: Text(
                step,
                style: TextStyle(
                  color: colorScheme.onPrimary,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 40,
                color: colorScheme.outlineVariant,
              ),
          ],
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  desc,
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                SizedBox(height: isLast ? 0 : 16),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
