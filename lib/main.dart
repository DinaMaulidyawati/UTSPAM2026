import 'package:flutter/material.dart';
import 'soal_1.dart';
import 'soal_2.dart';
import 'soal_3.dart';

// ============================================================================
// MAIN.DART - MENU UTAMA PROJECT UTS PEMROGRAMAN APLIKASI MOBILE 2026
// Memanggil masing-masing file soal secara terpisah:
// - soal_1.dart : Aplikasi Pemesanan Sayur (Warung Mbak Uyang)
// - soal_2.dart : Aplikasi LMS Kampus
// - soal_3.dart : Aplikasi Seminar Kampus
// ============================================================================

void main() {
  runApp(const UtsMobileApp());
}

class UtsMobileApp extends StatelessWidget {
  const UtsMobileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UTS Pemrograman Aplikasi Mobile 2026',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6344EE),
        ),
      ),
      home: const MenuUtamaPage(),
    );
  }
}

/// Halaman Menu Utama untuk memilih Soal 1, Soal 2, atau Soal 3
class MenuUtamaPage extends StatelessWidget {
  const MenuUtamaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text(
          'UTS Pemrograman Mobile 2026',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF1F2937),
        elevation: 0,
        scrolledUnderElevation: 1,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Banner pengantar project UTS
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF4C2EC4), Color(0xFF7B5BF5)],
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF6344EE).withValues(alpha: 0.25),
                    blurRadius: 16,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Ujian Tengah Semester',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Departemen Informatika UISI • IF13AM13\nPilih salah satu soal di bawah ini untuk melihat tampilan UI.',
                    style: TextStyle(
                      fontSize: 13,
                      color: Color(0xFFE4DDFC),
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),

            const Text(
              'Daftar Soal UTS',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F2937),
              ),
            ),
            const SizedBox(height: 12),

            // ---------------------------------------------------------------
            // MENU SOAL 1 - APLIKASI PEMESANAN SAYUR
            // ---------------------------------------------------------------
            _buildSoalCard(
              context: context,
              title: 'Soal 1 – Aplikasi Pemesanan Sayur',
              subtitle: 'Warung Mbak Uyang • Tema Teal & Putih (4 Halaman)',
              icon: Icons.shopping_basket_rounded,
              accentColor: const Color(0xFF0E8293),
              bgIconColor: const Color(0xFFE0F2F4),
              onTapMain: () => _openPage(context, const Soal1Page()),
              shortcuts: [
                _ShortcutItem(
                  label: 'Beranda',
                  onTap: () => _openPage(context, const Soal1Page()),
                ),
                _ShortcutItem(
                  label: 'Keranjang Kosong',
                  onTap: () =>
                      _openPage(context, const Soal1KeranjangKosongPage()),
                ),
                _ShortcutItem(
                  label: 'Keranjang Terisi',
                  onTap: () =>
                      _openPage(context, const Soal1KeranjangTerisiPage()),
                ),
                _ShortcutItem(
                  label: 'Pembayaran Berhasil',
                  onTap: () =>
                      _openPage(context, const Soal1PembayaranBerhasilPage()),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // ---------------------------------------------------------------
            // MENU SOAL 2 - APLIKASI LMS KAMPUS
            // ---------------------------------------------------------------
            _buildSoalCard(
              context: context,
              title: 'Soal 2 – Aplikasi LMS Kampus',
              subtitle: 'Future of Learning • Tema Ungu & Lavender (5 Kondisi)',
              icon: Icons.school_rounded,
              accentColor: const Color(0xFF6B46E5),
              bgIconColor: const Color(0xFFEDE9FE),
              onTapMain: () => _openPage(context, const Soal2Page()),
              shortcuts: [
                _ShortcutItem(
                  label: 'Gagal Memuat',
                  onTap: () => _openPage(context, const Soal2Page()),
                ),
                _ShortcutItem(
                  label: 'Menghubungkan',
                  onTap: () =>
                      _openPage(context, const Soal2MenghubungkanPage()),
                ),
                _ShortcutItem(
                  label: '2 Kelas',
                  onTap: () =>
                      _openPage(context, const Soal2KelasBanyakPage()),
                ),
                _ShortcutItem(
                  label: '1 Kelas',
                  onTap: () => _openPage(context, const Soal2KelasSatuPage()),
                ),
                _ShortcutItem(
                  label: 'Kosong (0)',
                  onTap: () =>
                      _openPage(context, const Soal2KelasKosongPage()),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // ---------------------------------------------------------------
            // MENU SOAL 3 - APLIKASI SEMINAR KAMPUS
            // ---------------------------------------------------------------
            _buildSoalCard(
              context: context,
              title: 'Soal 3 – Aplikasi Seminar Kampus',
              subtitle:
                  'Pendaftaran Seminar • Tema Ungu & Lavender (4 Halaman)',
              icon: Icons.mic_rounded,
              accentColor: const Color(0xFF4F46E5),
              bgIconColor: const Color(0xFFE0E7FF),
              onTapMain: () => _openPage(context, const Soal3Page()),
              shortcuts: [
                _ShortcutItem(
                  label: 'Beranda',
                  onTap: () => _openPage(context, const Soal3Page()),
                ),
                _ShortcutItem(
                  label: 'Langkah 1 (Tiket)',
                  onTap: () =>
                      _openPage(context, const Soal3PilihTiketPage()),
                ),
                _ShortcutItem(
                  label: 'Langkah 2 (Data)',
                  onTap: () =>
                      _openPage(context, const Soal3PeriksaDataPage()),
                ),
                _ShortcutItem(
                  label: 'Berhasil',
                  onTap: () =>
                      _openPage(context, const Soal3PendaftaranBerhasilPage()),
                ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  /// Navigasi sederhana menggunakan Navigator.push
  void _openPage(BuildContext context, Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  /// Kartu pilihan soal lengkap dengan pintasan langsung ke tiap tampilan
  Widget _buildSoalCard({
    required BuildContext context,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color accentColor,
    required Color bgIconColor,
    required VoidCallback onTapMain,
    required List<_ShortcutItem> shortcuts,
  }) {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: Color(0xFFE5E7EB)),
      ),
      child: InkWell(
        onTap: onTapMain,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: bgIconColor,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(icon, color: accentColor, size: 26),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1F2937),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          subtitle,
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: Color(0xFF6B7280),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 16,
                    color: accentColor,
                  ),
                ],
              ),
              const SizedBox(height: 14),

              // Pintasan langsung untuk mempermudah preview tiap layar/kondisi
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: shortcuts.map((item) {
                  return InkWell(
                    onTap: item.onTap,
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: bgIconColor.withValues(alpha: 0.7),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(
                        item.label,
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          color: accentColor,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Model sederhana untuk tombol pintasan preview di menu utama
class _ShortcutItem {
  const _ShortcutItem({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;
}
