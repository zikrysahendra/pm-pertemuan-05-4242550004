import 'package:material_ui/material_ui.dart';

class KartuKontak extends StatelessWidget {
  const KartuKontak({super.key});

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: Column(
        children: [
          ListTile(
            leading: Icon(Icons.location_on_outlined),
            title: Text('Alamat'),
            subtitle: Text('Jl. Setia Budi No. 120, Medan'),
          ),
          Divider(height: 1),
          ListTile(
            leading: Icon(Icons.phone_outlined),
            title: Text('Telepon'),
            subtitle: Text('0812-0000-0000'),
          ),
          Divider(height: 1),
          ListTile(
            leading: Icon(Icons.access_time),
            title: Text('Jam Operasional'),
            subtitle: Text('Setiap hari, 09.00 - 21.00 WIB'),
          ),
        ],
      ),
    );
  }
}
