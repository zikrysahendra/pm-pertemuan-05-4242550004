# Dapur Deli — Aplikasi UMKM Kuliner Medan

Aplikasi Flutter satu halaman untuk memperkenalkan UMKM kuliner fiktif Dapur Deli yang menyediakan berbagai makanan dan oleh-oleh khas Medan. Aplikasi ini dibuat menggunakan Flutter dengan pendekatan Material Design 3.

## 1. Identitas

- **Nama:** M. Zikry Sahendra Chan
- **NIM:** 4242550004
- **Kelas:** PSIK - 24C
- **Mata Kuliah:** Pemrograman Mobile
- **Tugas:** Tugas Rutin 5

## 2. Fitur Aplikasi

- Menampilkan identitas, deskripsi, dan gambar usaha.
- Menampilkan informasi alamat, nomor telepon, dan jam operasional.
- Menyediakan empat menu kuliner beserta harga dan kategorinya.
- Menandai menu sebagai favorit menggunakan tombol ikon hati.
- Menampilkan SnackBar ketika menu ditambahkan atau dihapus dari favorit.
- Mendukung mode terang dan gelap.
- Menggunakan komponen Material Design 3.

## 3. Diagram Widget Tree

Diagram berikut menggambarkan struktur hierarki widget pada aplikasi Dapur Deli, termasuk pembagian StatelessWidget dan StatefulWidget.

```mermaid
flowchart TD
    A["AplikasiUmkm<br/>StatefulWidget"] --> B["MaterialApp"]
    B --> C["HalamanUmkm<br/>StatelessWidget"]
    C --> D["Scaffold"]

    D --> E["AppBar"]
    E --> F["Switch Tema"]

    D --> G["ListView"]

    G --> H["HeaderUsaha<br/>StatelessWidget"]
    H --> H1["Card"]
    H1 --> H2["Image dan Informasi Usaha"]
    H1 --> H3["FilledButton dan OutlinedButton"]

    G --> I["KartuKontak<br/>StatelessWidget"]
    I --> I1["Card"]
    I1 --> I2["ListTile Alamat"]
    I1 --> I3["ListTile Telepon"]
    I1 --> I4["ListTile Jam Operasional"]

    G --> J["Bagian Daftar Menu"]
    J --> K["KartuMenu x 4<br/>StatelessWidget"]
    K --> K1["Card dan Informasi Menu"]
    K --> L["TombolFavorit<br/>StatefulWidget"]
    L --> L1["IconButton"]
    L1 --> L2["SnackBar"]

    classDef stateful fill:#dbeafe,stroke:#2563eb,color:#1e3a8a
    classDef stateless fill:#dcfce7,stroke:#16a34a,color:#14532d
    class A,L stateful
    class C,H,I,K stateless
```

**Keterangan:**
- Biru: StatefulWidget, yaitu `AplikasiUmkm` dan `TombolFavorit`.
- Hijau: StatelessWidget, yaitu `HalamanUmkm`, `HeaderUsaha`, `KartuKontak`, dan `KartuMenu`.

## 4. Screenshot Aplikasi

### Mode Terang

![Tampilan Dapur Deli Mode Terang](screenshots/mode-terang.png)

### Mode Gelap

![Tampilan Dapur Deli Mode Gelap](screenshots/mode-gelap.png)

### Interaksi Favorit

![Pengujian Tombol Favorit](screenshots/interaksi-favorit.png)

## 5. Penjelasan Widget Tree, Element Tree, Render Tree, StatelessWidget, dan StatefulWidget

Dalam Flutter, widget tree merupakan struktur hierarki widget yang menggambarkan susunan antarmuka aplikasi. Pada aplikasi Dapur Deli, `AplikasiUmkm` menjadi widget utama yang membungkus `MaterialApp`, kemudian menampilkan `HalamanUmkm` sebagai halaman utama. Element tree merupakan struktur objek yang menghubungkan widget dengan identitas dan state selama proses pembaruan tampilan. Sementara itu, render tree bertanggung jawab mengatur layout, ukuran, posisi, dan proses menggambar elemen visual ke layar. Ketiga struktur tersebut bekerja bersama agar perubahan antarmuka dapat ditampilkan dengan tepat dan efisien.

Pemilihan `StatefulWidget` diterapkan pada `AplikasiUmkm` karena aplikasi menyimpan kondisi tema terang atau gelap yang dapat berubah melalui `setState()`. `TombolFavorit` juga menggunakan `StatefulWidget` karena status favorit berubah ketika pengguna menekan ikon hati. Sebaliknya, `HalamanUmkm`, `HeaderUsaha`, `KartuKontak`, dan `KartuMenu` menggunakan `StatelessWidget` karena berfungsi menyusun dan menampilkan informasi tanpa mengelola perubahan state internal. Ketika state berubah, Flutter membangun ulang bagian widget yang terpengaruh dan memperbarui elemen visual yang diperlukan. Pemisahan ini membuat kode lebih terstruktur, komponen lebih mudah digunakan kembali, dan pengelolaan state lebih terarah.

## 6. Cara Menjalankan Aplikasi

Pastikan Flutter SDK telah terpasang, kemudian jalankan:

```bash
flutter pub get
flutter run
```

Untuk pemeriksaan dan pengujian:

```bash
flutter analyze
flutter test
```

## 7. Pernyataan Penggunaan AI

AI digunakan sebagai alat bantu untuk memahami arsitektur Flutter, menyusun struktur widget, membantu implementasi kode, dan menyusun dokumentasi. Penyesuaian kode, pengujian aplikasi, serta verifikasi hasil dilakukan secara langsung oleh mahasiswa.