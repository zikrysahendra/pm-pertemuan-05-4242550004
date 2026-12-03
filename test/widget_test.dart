import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tugas_rutin_5_umkm_medan/widgets/tombol_favorit.dart';

void main() {
  testWidgets('Ikon favorit berubah ketika tombol ditekan', (
    WidgetTester tester,
  ) async {
    // Membuat lingkungan pengujian untuk tombol favorit.
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: TombolFavorit(namaMenu: 'Soto Medan')),
      ),
    );

    // Memastikan kondisi awal menggunakan ikon hati kosong.
    expect(find.byIcon(Icons.favorite_border), findsOneWidget);
    expect(find.byIcon(Icons.favorite), findsNothing);

    // Menekan tombol favorit.
    await tester.tap(find.byIcon(Icons.favorite_border));
    await tester.pump();

    // Memastikan ikon berubah menjadi hati terisi.
    expect(find.byIcon(Icons.favorite), findsOneWidget);
    expect(find.byIcon(Icons.favorite_border), findsNothing);

    // Memastikan SnackBar ditampilkan.
    expect(find.text('Soto Medan ditambahkan ke favorit'), findsOneWidget);
  });
}
