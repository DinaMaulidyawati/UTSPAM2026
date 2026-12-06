import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uts_pam_2026/main.dart';
import 'package:uts_pam_2026/soal_1.dart';
import 'package:uts_pam_2026/soal_2.dart';
import 'package:uts_pam_2026/soal_3.dart';

void main() {
  /// Pengujian semua halaman pada ukuran layar Android kecil (360x640)
  /// untuk memastikan tidak ada error runtime maupun RenderFlex overflow.
  Future<void> pumpScreen(WidgetTester tester, Widget screen) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(MaterialApp(home: screen));
    await tester.pump();
    expect(tester.takeException(), isNull);
  }

  testWidgets('Menu utama menampilkan pilihan Soal 1, Soal 2, dan Soal 3',
      (WidgetTester tester) async {
    await pumpScreen(tester, const MenuUtamaPage());
    expect(find.text('Soal 1 – Aplikasi Pemesanan Sayur'), findsOneWidget);
    expect(find.text('Soal 2 – Aplikasi LMS Kampus'), findsOneWidget);
    expect(find.text('Soal 3 – Aplikasi Seminar Kampus'), findsOneWidget);
  });

  testWidgets('Soal 1 - seluruh 4 tampilan render tanpa overflow',
      (WidgetTester tester) async {
    await pumpScreen(tester, const Soal1Page());
    expect(find.text('Sayuran Tersedia'), findsOneWidget);

    await pumpScreen(tester, const Soal1KeranjangKosongPage());
    expect(find.text('Keranjang masih kosong'), findsOneWidget);

    await pumpScreen(tester, const Soal1KeranjangTerisiPage());
    expect(find.text('Bayam Segar'), findsOneWidget);

    await pumpScreen(tester, const Soal1PembayaranBerhasilPage());
    expect(find.text('Pembayaran'), findsOneWidget);
    expect(find.text('Berhasil'), findsOneWidget);
  });

  testWidgets('Soal 2 - seluruh 5 kondisi render tanpa overflow',
      (WidgetTester tester) async {
    await pumpScreen(tester, const Soal2Page());
    expect(find.text('Coba Lagi'), findsOneWidget);

    await pumpScreen(tester, const Soal2MenghubungkanPage());
    expect(find.text('Menghubungkan kembali...'), findsOneWidget);

    await pumpScreen(tester, const Soal2KelasBanyakPage());
    expect(find.text('Basis Data'), findsOneWidget);
    expect(find.text('Pemrograman Flutter'), findsOneWidget);

    await pumpScreen(tester, const Soal2KelasSatuPage());
    expect(find.text('1 kelas'), findsOneWidget);

    await pumpScreen(tester, const Soal2KelasKosongPage());
    expect(find.text('0 kelas'), findsOneWidget);
  });

  testWidgets('Soal 3 - seluruh 4 tampilan render tanpa overflow',
      (WidgetTester tester) async {
    await pumpScreen(tester, const Soal3Page());
    expect(find.text('Temukan Acara'), findsOneWidget);

    await pumpScreen(tester, const Soal3PilihTiketPage());
    expect(find.text('Pilih Tiket'), findsOneWidget);
    expect(find.text('Tiket Reguler'), findsOneWidget);

    await pumpScreen(tester, const Soal3PeriksaDataPage());
    expect(find.text('Periksa Data'), findsOneWidget);
    expect(find.text('Ringkasan Pendaftaran'), findsOneWidget);

    await pumpScreen(tester, const Soal3PendaftaranBerhasilPage());
    expect(find.text('Pendaftaran Berhasil'), findsOneWidget);
  });
}
