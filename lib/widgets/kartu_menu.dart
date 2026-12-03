import 'package:material_ui/material_ui.dart';

import 'tombol_favorit.dart';

class KartuMenu extends StatelessWidget {
  final String nama;
  final int harga;
  final String kategori;
  final String deskripsi;

  const KartuMenu({
    super.key,
    required this.nama,
    required this.harga,
    required this.kategori,
    this.deskripsi = '',
  });

  String _formatHarga(int nominal) {
    final String angka = nominal.toString().replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (match) => '${match.group(1) ?? ''}.',
    );

    return 'Rp$angka';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    nama,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Chip(
                    label: Text(kategori),
                    avatar: const Icon(Icons.restaurant, size: 16),
                  ),
                  if (deskripsi.isNotEmpty) ...[
                    Text(deskripsi, style: theme.textTheme.bodyMedium),
                  ],
                  const SizedBox(height: 8),
                  Text(
                    _formatHarga(harga),
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            TombolFavorit(namaMenu: nama),
          ],
        ),
      ),
    );
  }
}
