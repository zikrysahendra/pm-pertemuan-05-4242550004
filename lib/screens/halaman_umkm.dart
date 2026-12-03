import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../widgets/header_usaha.dart';
import '../widgets/kartu_kontak.dart';
import '../widgets/kartu_menu.dart';

// Key untuk menuju bagian daftar menu.
final GlobalKey _menuSectionKey = GlobalKey();

class HalamanUmkm extends StatelessWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  const HalamanUmkm({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  void _tampilkanPesan(BuildContext context, String pesan) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(pesan), behavior: SnackBarBehavior.floating),
      );
  }

  Future<void> _salinAlamat(BuildContext context) async {
    await Clipboard.setData(
      const ClipboardData(text: 'Jl. Setia Budi No. 120, Medan'),
    );

    if (!context.mounted) return;

    _tampilkanPesan(context, 'Alamat berhasil disalin.');
  }

  void _menujuDaftarMenu() {
    final menuContext = _menuSectionKey.currentContext;

    if (menuContext != null) {
      Scrollable.ensureVisible(
        menuContext,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Dapur Deli',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          const Icon(Icons.light_mode_outlined),
          Switch(value: isDarkMode, onChanged: onThemeChanged),
          const Icon(Icons.dark_mode_outlined),
          const SizedBox(width: 12),
        ],
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Identitas dan gambar usaha.
          HeaderUsaha(
            nama: 'Dapur Deli',
            deskripsi:
                'Nikmati kelezatan kuliner khas Medan. '
                'Dibuat dengan bahan pilihan dan cita rasa lokal.',
            imageUrl: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=1200&q=85',
            onLihatMenu: _menujuDaftarMenu,
            onHubungi: () {
              _tampilkanPesan(context, 'Hubungi Dapur Deli: 0812-0000-0000');
            },
          ),

          const SizedBox(height: 24),

          // Bagian informasi kontak.
          Text(
            'Informasi Usaha',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),

          const KartuKontak(),

          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: () => _salinAlamat(context),
              icon: const Icon(Icons.copy),
              label: const Text('Salin Alamat'),
            ),
          ),

          const SizedBox(height: 16),

          // Bagian daftar menu.
          Container(
            key: _menuSectionKey,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Menu Kami',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    _tampilkanPesan(
                      context,
                      'Harga menu dapat berubah sesuai ketersediaan.',
                    );
                  },
                  child: const Text('Info Harga'),
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          const KartuMenu(
            nama: 'Soto Medan',
            harga: 25000,
            kategori: 'Makanan Berat',
            deskripsi: 'Soto khas Medan dengan kuah santan gurih.',
          ),

          const KartuMenu(
            nama: 'Bihun Bebek',
            harga: 30000,
            kategori: 'Makanan Berat',
            deskripsi: 'Bihun hangat dengan suwiran bebek pilihan.',
          ),

          const KartuMenu(
            nama: 'Lontong Medan',
            harga: 18000,
            kategori: 'Sarapan',
            deskripsi: 'Lontong dengan sayur dan sambal khas Medan.',
          ),

          const KartuMenu(
            nama: 'Bika Ambon',
            harga: 45000,
            kategori: 'Oleh-Oleh',
            deskripsi: 'Kue tradisional dengan tekstur berserat.',
          ),

          const SizedBox(height: 20),

          Center(
            child: Text(
              'Terima kasih telah mendukung UMKM lokal Medan!',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium,
            ),
          ),

          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
