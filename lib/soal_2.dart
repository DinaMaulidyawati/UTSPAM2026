import 'package:flutter/material.dart';

// ============================================================================
// SOAL 2 - APLIKASI LMS KAMPUS
// Referensi Desain: PDF Halaman 4
// Dominasi warna: Ungu, Putih, dan Lavender.
// Berisi 5 kondisi tampilan terpisah yang mudah dipreview:
// 1. Soal2Page (Gagal Memuat Kelas)
// 2. Soal2MenghubungkanPage (Menghubungkan Kembali)
// 3. Soal2KelasBanyakPage (Kelas Tersimpan - 2 Kelas)
// 4. Soal2KelasSatuPage (Kelas Tersimpan - 1 Kelas)
// 5. Soal2KelasKosongPage (Belum Ada Kelas Tersimpan)
// ============================================================================

const Color _lmsPurpleDark = Color(0xFF5430B8);
const Color _lmsPurplePrimary = Color(0xFF6B46E5);
const Color _lmsPurpleLight = Color(0xFF8B6DFB);
const Color _lmsLavenderSoft = Color(0xFFF3F0FF);
const Color _lmsLavenderBorder = Color(0xFFE4DDFC);
const Color _lmsTextDark = Color(0xFF1E1B4B);
const Color _lmsTextGrey = Color(0xFF6B7280);

/// ===========================================================================
/// 1. HALAMAN GAGAL MEMUAT KELAS
/// ===========================================================================
class Soal2Page extends StatelessWidget {
  const Soal2Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Header ungu bergelombang khas LMS Kampus
          const _LmsHeader(),

          // Konten utama dengan latar gradasi lavender lembut
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFFF7F4FF),
                    Colors.white,
                    Color(0xFFF3EEFF),
                  ],
                ),
              ),
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 28,
                    vertical: 20,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Ilustrasi cloud dengan tanda silang merah
                      _buildErrorCloudIllustration(),
                      const SizedBox(height: 24),

                      const Text(
                        'Tidak dapat memuat\nkelas dari server',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: _lmsTextDark,
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: 10),

                      const Text(
                        'Periksa koneksi internetmu\ndan coba lagi.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13.5,
                          color: _lmsTextGrey,
                          height: 1.45,
                        ),
                      ),
                      const SizedBox(height: 26),

                      // Tombol Coba Lagi -> berpindah ke halaman Menghubungkan Kembali
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const Soal2MenghubungkanPage(),
                              ),
                            );
                          },
                          icon: const Icon(Icons.refresh_rounded, size: 20),
                          label: const Text(
                            'Coba Lagi',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _lmsPurplePrimary,
                            foregroundColor: Colors.white,
                            elevation: 3,
                            shadowColor:
                                _lmsPurplePrimary.withValues(alpha: 0.35),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),

                      const Text(
                        'Kelas tersimpan tetap dapat dibuka.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12,
                          color: _lmsTextGrey,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Bottom Navigation (Tab Beranda aktif)
          const _LmsBottomNav(
            isHomeActive: true,
            savedCount: 2,
          ),
        ],
      ),
    );
  }

  /// Ilustrasi awan dengan badge silang merah menyerupai referensi PDF halaman 4
  Widget _buildErrorCloudIllustration() {
    return SizedBox(
      width: 150,
      height: 120,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Lingkaran latar belakang lavender lembut
          Container(
            width: 112,
            height: 112,
            decoration: const BoxDecoration(
              color: Color(0xFFECE6FF),
              shape: BoxShape.circle,
            ),
          ),
          // Aksen garis kecil dekoratif di sekitar awan
          Positioned(
            top: 12,
            left: 20,
            child: Container(
              width: 12,
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFFF97316),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          Positioned(
            top: 18,
            right: 18,
            child: Container(
              width: 10,
              height: 4,
              decoration: BoxDecoration(
                color: _lmsPurpleLight,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          // Ikon awan utama
          const Icon(
            Icons.cloud_rounded,
            size: 92,
            color: Color(0xFF7B93F5),
          ),
          // Badge lingkaran merah dengan tanda silang di kanan bawah awan
          Positioned(
            right: 22,
            bottom: 14,
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: const Color(0xFFEF4444),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 3),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFEF4444).withValues(alpha: 0.35),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(
                Icons.close_rounded,
                color: Colors.white,
                size: 22,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// ===========================================================================
/// 2. HALAMAN MENGHUBUNGKAN KEMBALI
/// ===========================================================================
class Soal2MenghubungkanPage extends StatelessWidget {
  const Soal2MenghubungkanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Header LMS Kampus
          const _LmsHeader(),

          // Area tengah: ilustrasi topi wisuda & buku, loading indicator, dan teks status
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFFF7F4FF),
                    Colors.white,
                    Color(0xFFF3EEFF),
                  ],
                ),
              ),
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 28,
                    vertical: 20,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Ilustrasi laptop, topi wisuda, dan buku
                      _buildReconnectingIllustration(),
                      const SizedBox(height: 28),

                      // Loading indicator berwarna ungu
                      const SizedBox(
                        width: 40,
                        height: 40,
                        child: CircularProgressIndicator(
                          strokeWidth: 4,
                          color: _lmsPurplePrimary,
                          backgroundColor: Color(0xFFE3DCFE),
                        ),
                      ),
                      const SizedBox(height: 22),

                      const Text(
                        'Menghubungkan kembali...',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          color: _lmsTextDark,
                        ),
                      ),
                      const SizedBox(height: 8),

                      const Text(
                        'Memuat daftar kelas dari server...',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13.5,
                          color: _lmsTextGrey,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Bottom Navigation (Tab Beranda aktif)
          const _LmsBottomNav(
            isHomeActive: true,
            savedCount: 2,
          ),
        ],
      ),
    );
  }

  /// Ilustrasi topi wisuda di atas laptop dan buku sederhana menggunakan widget Flutter
  Widget _buildReconnectingIllustration() {
    return SizedBox(
      width: 170,
      height: 130,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Lingkaran latar lavender lembut
          Container(
            width: 122,
            height: 122,
            decoration: const BoxDecoration(
              color: Color(0xFFECE6FF),
              shape: BoxShape.circle,
            ),
          ),
          // Layar laptop ungu
          Positioned(
            top: 16,
            left: 26,
            child: Container(
              width: 96,
              height: 68,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [_lmsPurpleLight, _lmsPurplePrimary],
                ),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white, width: 3),
                boxShadow: [
                  BoxShadow(
                    color: _lmsPurplePrimary.withValues(alpha: 0.25),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: const Icon(
                Icons.school_rounded,
                color: Colors.white,
                size: 40,
              ),
            ),
          ),
          // Bagian keyboard/alas laptop
          Positioned(
            bottom: 30,
            left: 16,
            child: Container(
              width: 116,
              height: 14,
              decoration: BoxDecoration(
                color: const Color(0xFFB39DFF),
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
          // Ikon buku kecil berwarna oranye di samping kanan bawah
          Positioned(
            right: 14,
            bottom: 24,
            child: Container(
              width: 48,
              height: 44,
              decoration: BoxDecoration(
                color: const Color(0xFFFFB74D),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.white, width: 2.5),
                boxShadow: [
                  BoxShadow(
                    color: Colors.orange.withValues(alpha: 0.25),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(
                Icons.menu_book_rounded,
                color: Colors.white,
                size: 24,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// ===========================================================================
/// 3. HALAMAN KELAS TERSIMPAN DENGAN BEBERAPA KELAS (2 KELAS)
/// ===========================================================================
class Soal2KelasBanyakPage extends StatelessWidget {
  const Soal2KelasBanyakPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Header LMS Kampus
          const _LmsHeader(),

          // Konten daftar kelas tersimpan
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFFF7F4FF),
                    Colors.white,
                    Color(0xFFF3EEFF),
                  ],
                ),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Judul bagian + lencana jumlah kelas
                    const _SavedSectionTitle(badgeText: '2 kelas'),
                    const SizedBox(height: 14),

                    // Kartu informasi Mode Offline (sesuai referensi PDF)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF8E6),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: const Color(0xFFFDE5B0)),
                      ),
                      child: const Row(
                        children: [
                          Icon(
                            Icons.offline_pin_rounded,
                            color: Color(0xFFD97706),
                            size: 24,
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Mode Offline',
                                  style: TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF92400E),
                                  ),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  'Menampilkan informasi kelas dari penyimpanan lokal',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Color(0xFF9A6B22),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Kartu Kelas 1: Basis Data
                    _LmsCourseCard(
                      title: 'Basis Data',
                      instructor: 'Sinta',
                      icon: Icons.storage_rounded,
                      iconBgColor: const Color(0xFF5B42F3),
                      onDeleteTap: () {
                        // Simulasi preview ke kondisi 1 kelas tersimpan
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const Soal2KelasSatuPage(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 14),

                    // Kartu Kelas 2: Pemrograman Flutter
                    _LmsCourseCard(
                      title: 'Pemrograman Flutter',
                      instructor: 'Andi',
                      icon: Icons.code_rounded,
                      iconBgColor: const Color(0xFF2563EB),
                      onDeleteTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const Soal2KelasSatuPage(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 24),

                    // Ilustrasi dekoratif kecil di kanan bawah sesuai referensi
                    const _LmsBottomDecoration(),
                  ],
                ),
              ),
            ),
          ),

          // Bottom Navigation (Tab Tersimpan aktif)
          const _LmsBottomNav(
            isHomeActive: false,
            savedCount: 2,
          ),
        ],
      ),
    );
  }
}

/// ===========================================================================
/// 4. HALAMAN KELAS TERSIMPAN DENGAN SATU KELAS (1 KELAS)
/// ===========================================================================
class Soal2KelasSatuPage extends StatelessWidget {
  const Soal2KelasSatuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Header LMS Kampus
          const _LmsHeader(),

          // Konten daftar 1 kelas tersimpan
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFFF7F4FF),
                    Colors.white,
                    Color(0xFFF3EEFF),
                  ],
                ),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Judul bagian + lencana 1 kelas
                    const _SavedSectionTitle(badgeText: '1 kelas'),
                    const SizedBox(height: 16),

                    // Satu Kartu Kelas: Pemrograman Flutter
                    _LmsCourseCard(
                      title: 'Pemrograman Flutter',
                      instructor: 'Andi',
                      icon: Icons.code_rounded,
                      iconBgColor: const Color(0xFF2563EB),
                      onDeleteTap: () {
                        // Simulasi preview ke kondisi belum ada kelas tersimpan
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const Soal2KelasKosongPage(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 16),

                    // Kartu info hijau "Disimpan di perangkat" sesuai referensi PDF
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEAF8EF),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: const Color(0xFFC6EED5)),
                      ),
                      child: const Row(
                        children: [
                          Icon(
                            Icons.check_circle_rounded,
                            color: Color(0xFF16A34A),
                            size: 24,
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Disimpan di perangkat',
                                  style: TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF166534),
                                  ),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  'Informasi kelas favorit tersedia meskipun tanpa internet.',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Color(0xFF2F6F45),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 36),

                    // Dekorasi buku di bagian bawah
                    const _LmsBottomDecoration(),
                  ],
                ),
              ),
            ),
          ),

          // Bottom Navigation (Tab Tersimpan 1 aktif)
          const _LmsBottomNav(
            isHomeActive: false,
            savedCount: 1,
          ),
        ],
      ),
    );
  }
}

/// ===========================================================================
/// 5. HALAMAN BELUM ADA KELAS TERSIMPAN (0 KELAS)
/// ===========================================================================
class Soal2KelasKosongPage extends StatelessWidget {
  const Soal2KelasKosongPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Header LMS Kampus
          const _LmsHeader(),

          // Konten kondisi kosong
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFFF7F4FF),
                    Colors.white,
                    Color(0xFFF3EEFF),
                  ],
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Judul bagian + lencana 0 kelas
                    const _SavedSectionTitle(badgeText: '0 kelas'),

                    // Ilustrasi kotak hadiah / kotak kosong di tengah layar
                    Expanded(
                      child: Center(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _buildEmptyBoxIllustration(),
                              const SizedBox(height: 22),
                              const Text(
                                'Belum ada kelas\ntersimpan',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: _lmsTextDark,
                                  height: 1.3,
                                ),
                              ),
                              const SizedBox(height: 10),
                              const Text(
                                'Simpan kelas favorit dari tab Beranda\nagar informasinya tersedia secara offline.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 13.5,
                                  color: _lmsTextGrey,
                                  height: 1.45,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Bottom Navigation (Tab Tersimpan 0 aktif)
          const _LmsBottomNav(
            isHomeActive: false,
            savedCount: 0,
          ),
        ],
      ),
    );
  }

  /// Ilustrasi kotak kosong / kotak hadiah dengan bintang emas sesuai referensi PDF
  Widget _buildEmptyBoxIllustration() {
    return SizedBox(
      width: 150,
      height: 132,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Lingkaran lavender lembut
          Container(
            width: 118,
            height: 118,
            decoration: const BoxDecoration(
              color: Color(0xFFECE6FF),
              shape: BoxShape.circle,
            ),
          ),
          // Kartu kuning berbintang keluar dari atas kotak
          Positioned(
            top: 10,
            child: Container(
              width: 52,
              height: 54,
              decoration: BoxDecoration(
                color: const Color(0xFFFFD54F),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.amber.withValues(alpha: 0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(
                Icons.star_rounded,
                color: Colors.white,
                size: 32,
              ),
            ),
          ),
          // Kotak utama warna biru-ungu
          Positioned(
            bottom: 14,
            child: Container(
              width: 96,
              height: 62,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF7B93F5), Color(0xFF5C6CE8)],
                ),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.white, width: 3),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF5C6CE8).withValues(alpha: 0.25),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: const Icon(
                Icons.card_giftcard_rounded,
                color: Colors.white,
                size: 30,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// KOMPONEN BERSAMA UNTUK SELURUH HALAMAN SOAL 2 (HEADER, KARTU, BOTTOM NAV)
// ============================================================================

/// Header ungu gradasi khas LMS Kampus
class _LmsHeader extends StatelessWidget {
  const _LmsHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [_lmsPurpleDark, _lmsPurplePrimary, _lmsPurpleLight],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
          child: Row(
            children: [
              // Tombol kembali ke menu utama soal
              InkWell(
                onTap: () => Navigator.pop(context),
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.16),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.arrow_back_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ),
              const SizedBox(width: 12),

              // Ikon topi wisuda dalam kotak putih membulat
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.school_rounded,
                  color: _lmsPurplePrimary,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),

              // Judul & subjudul aplikasi
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'LMS Kampus',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      'Future of Learning',
                      style: TextStyle(
                        fontSize: 11.5,
                        color: Color(0xFFDCD3FF),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Baris judul "Kelas Tersimpan" beserta badge jumlah kelas
class _SavedSectionTitle extends StatelessWidget {
  const _SavedSectionTitle({required this.badgeText});

  final String badgeText;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Expanded(
          child: Text(
            'Kelas Tersimpan',
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: _lmsTextDark,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          decoration: BoxDecoration(
            color: _lmsLavenderSoft,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: _lmsLavenderBorder),
          ),
          child: Text(
            badgeText,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: _lmsPurplePrimary,
            ),
          ),
        ),
      ],
    );
  }
}

/// Kartu kelas tersimpan dengan ikon, nama kelas, nama pengajar, dan tombol hapus
class _LmsCourseCard extends StatelessWidget {
  const _LmsCourseCard({
    required this.title,
    required this.instructor,
    required this.icon,
    required this.iconBgColor,
    required this.onDeleteTap,
  });

  final String title;
  final String instructor;
  final IconData icon;
  final Color iconBgColor;
  final VoidCallback onDeleteTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _lmsLavenderBorder),
        boxShadow: [
          BoxShadow(
            color: _lmsPurplePrimary.withValues(alpha: 0.06),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          // Ikon mata kuliah
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: iconBgColor,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: Colors.white, size: 28),
          ),
          const SizedBox(width: 14),

          // Nama kelas dan pengajar
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.bold,
                    color: _lmsTextDark,
                  ),
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    const Icon(
                      Icons.person_outline_rounded,
                      size: 15,
                      color: _lmsTextGrey,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        instructor,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13,
                          color: _lmsTextGrey,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Tombol Hapus di kanan kartu
          InkWell(
            onTap: onDeleteTap,
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF1F2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.delete_outline_rounded,
                    color: Color(0xFFEF4444),
                    size: 19,
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Hapus',
                    style: TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFFEF4444),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Dekorasi buku & topi wisuda kecil di kanan bawah halaman daftar tersimpan
class _LmsBottomDecoration extends StatelessWidget {
  const _LmsBottomDecoration();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: _lmsLavenderSoft,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.menu_book_rounded, color: _lmsPurplePrimary, size: 22),
            SizedBox(width: 8),
            Icon(Icons.school_rounded, color: Color(0xFFF59E0B), size: 22),
          ],
        ),
      ),
    );
  }
}

/// Bottom Navigation Bar dengan menu Beranda dan Tersimpan
class _LmsBottomNav extends StatelessWidget {
  const _LmsBottomNav({
    required this.isHomeActive,
    required this.savedCount,
  });

  final bool isHomeActive;
  final int savedCount;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        border: const Border(
          top: BorderSide(color: Color(0xFFEEEAFD)),
        ),
        boxShadow: [
          BoxShadow(
            color: _lmsPurplePrimary.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            // Menu Beranda
            Expanded(
              child: _buildNavItem(
                label: 'Beranda',
                icon: isHomeActive
                    ? Icons.explore_rounded
                    : Icons.explore_outlined,
                isActive: isHomeActive,
                onTap: () {
                  if (!isHomeActive) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const Soal2Page()),
                    );
                  }
                },
              ),
            ),

            // Menu Tersimpan
            Expanded(
              child: _buildNavItem(
                label: 'Tersimpan ($savedCount)',
                icon: isHomeActive
                    ? Icons.bookmark_border_rounded
                    : Icons.bookmark_rounded,
                isActive: !isHomeActive,
                onTap: () {
                  if (isHomeActive) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const Soal2KelasBanyakPage(),
                      ),
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required String label,
    required IconData icon,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 6),
            decoration: BoxDecoration(
              color: isActive ? _lmsPurplePrimary : Colors.transparent,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(
              icon,
              size: 22,
              color: isActive ? Colors.white : _lmsTextGrey,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
              color: isActive ? _lmsPurplePrimary : _lmsTextGrey,
            ),
          ),
        ],
      ),
    );
  }
}
