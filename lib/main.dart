import 'package:material_ui/material_ui.dart';

import 'screens/halaman_umkm.dart';

void main() {
  runApp(const AplikasiUmkm());
}

class AplikasiUmkm extends StatefulWidget {
  const AplikasiUmkm({super.key});

  @override
  State<AplikasiUmkm> createState() => _AplikasiUmkmState();
}

class _AplikasiUmkmState extends State<AplikasiUmkm> {
  // Menyimpan pilihan tema aplikasi.
  ThemeMode _themeMode = ThemeMode.light;

  // Mengubah tema berdasarkan pilihan pengguna.
  void _ubahTema(bool isDark) {
    setState(() {
      _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dapur Deli',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,

      // Tema terang Material 3.
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF8B4513),
          brightness: Brightness.light,
        ),
      ),

      // Tema gelap Material 3.
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF8B4513),
          brightness: Brightness.dark,
        ),
      ),

      // Halaman utama aplikasi.
      home: HalamanUmkm(
        isDarkMode: _themeMode == ThemeMode.dark,
        onThemeChanged: _ubahTema,
      ),
    );
  }
}
