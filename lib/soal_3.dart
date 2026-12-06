import 'package:flutter/material.dart';

// ============================================================================
// SOAL 3 - APLIKASI SEMINAR KAMPUS
// Referensi Desain: PDF Halaman 5
// Dominasi warna: Ungu, Putih, dan Lavender.
// Berisi 4 tampilan utama terpisah:
// 1. Soal3Page (Halaman Beranda Seminar)
// 2. Soal3PilihTiketPage (Langkah 1 dari 2 - Pilih Tiket)
// 3. Soal3PeriksaDataPage (Langkah 2 dari 2 - Periksa Data)
// 4. Soal3PendaftaranBerhasilPage (Halaman Pendaftaran Berhasil)
// ============================================================================

const Color _semPurpleDark = Color(0xFF4C2EC4);
const Color _semPurplePrimary = Color(0xFF6344EE);
const Color _semPurpleLight = Color(0xFF8368FB);
const Color _semBgLavender = Color(0xFFF5F3FF);
const Color _semBorderLavender = Color(0xFFE4DDFC);
const Color _semTextDark = Color(0xFF1F1B4A);
const Color _semTextGrey = Color(0xFF6B7280);
const Color _semGreen = Color(0xFF22C55E);
const Color _semGreenSoft = Color(0xFFE9F9EF);

/// ===========================================================================
/// 1. HALAMAN BERANDA SEMINAR
/// ===========================================================================
class Soal3Page extends StatelessWidget {
  const Soal3Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _semBgLavender,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Banner ungu bagian atas dengan ilustrasi mikrofon dan menu kategori
            _buildTopBanner(context),

            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Judul bagian Temukan Acara
                  const Text(
                    'Seminar & Workshop',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: _semPurplePrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Temukan Acara',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: _semTextDark,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Pilih acara yang ingin kamu ikuti',
                    style: TextStyle(
                      fontSize: 13,
                      color: _semTextGrey,
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Kartu Acara 1: Seminar AI untuk Pemula
                  _buildEventCard(
                    context: context,
                    title: 'Seminar AI untuk Pemula',
                    subtitle: 'Seminar teknologi dan AI • 12 Des 2026',
                    statusText: 'Pendaftaran Dibuka',
                    icon: Icons.event_note_rounded,
                    iconColor: _semPurplePrimary,
                    iconBgColor: const Color(0xFFEDE9FE),
                  ),
                  const SizedBox(height: 14),

                  // Kartu Acara 2: Workshop Flutter
                  _buildEventCard(
                    context: context,
                    title: 'Workshop Flutter',
                    subtitle: 'Belajar membuat aplikasi • 19 Des 2026',
                    statusText: 'Pendaftaran Dibuka',
                    icon: Icons.lightbulb_outline_rounded,
                    iconColor: const Color(0xFF4F46E5),
                    iconBgColor: const Color(0xFFE0E7FF),
                  ),
                  const SizedBox(height: 16),

                  // Kartu Informasi Pendaftaran Seminar di bagian bawah
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const Soal3PilihTiketPage(),
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(18),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFECE8FF),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: _semBorderLavender),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 36,
                            height: 36,
                            decoration: const BoxDecoration(
                              color: _semPurplePrimary,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.info_outline_rounded,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 14),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Pendaftaran Seminar',
                                  style: TextStyle(
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.bold,
                                    color: _semTextDark,
                                  ),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  'Pilih salah satu acara untuk melanjutkan',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: _semTextGrey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.chevron_right_rounded,
                            color: _semPurplePrimary,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Footer aplikasi
                  const Center(
                    child: Text(
                      '© Seminar Kampus • 2026',
                      style: TextStyle(
                        fontSize: 12,
                        color: _semTextGrey,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Banner ungu bagian atas dengan ilustrasi mikrofon dan tab Seminar & Workshop
  Widget _buildTopBanner(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [_semPurpleDark, _semPurplePrimary, _semPurpleLight],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            // Ilustrasi mikrofon dekoratif di sebelah kanan banner
            Positioned(
              right: 12,
              bottom: 50,
              child: Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.mic_rounded,
                  size: 58,
                  color: Colors.white.withValues(alpha: 0.35),
                ),
              ),
            ),

            // Isi utama banner
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 12, 18, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Baris atas: tombol kembali, ikon & judul Seminar Kampus, notifikasi
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      InkWell(
                        onTap: () => Navigator.pop(context),
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.18),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.arrow_back_rounded,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.school_rounded,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Seminar Kampus',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'Temukan seminar terbaik untuk pengembangan diri',
                              style: TextStyle(
                                fontSize: 11.5,
                                color: Color(0xFFDCD3FF),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.18),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.notifications_none_rounded,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),

                  // Menu tab kategori Seminar dan Workshop
                  Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.08),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        // Menu Seminar (aktif)
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              color: _semPurplePrimary,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.campaign_rounded,
                                  color: Colors.white,
                                  size: 18,
                                ),
                                SizedBox(width: 6),
                                Flexible(
                                  child: Text(
                                    'Seminar',
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),

                        // Menu Workshop
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              color: _semBgLavender,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.laptop_mac_rounded,
                                  color: _semPurplePrimary,
                                  size: 18,
                                ),
                                SizedBox(width: 6),
                                Flexible(
                                  child: Text(
                                    'Workshop',
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.bold,
                                      color: _semPurplePrimary,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Kartu daftar acara seminar atau workshop
  Widget _buildEventCard({
    required BuildContext context,
    required String title,
    required String subtitle,
    required String statusText,
    required IconData icon,
    required Color iconColor,
    required Color iconBgColor,
  }) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const Soal3PilihTiketPage(),
          ),
        );
      },
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: _semBorderLavender),
          boxShadow: [
            BoxShadow(
              color: _semPurplePrimary.withValues(alpha: 0.06),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Ikon kategori acara
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: iconBgColor,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(icon, color: iconColor, size: 25),
                ),
                const SizedBox(width: 14),

                // Informasi judul, keterangan, dan status pendaftaran
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.bold,
                          color: _semTextDark,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: _semTextGrey,
                        ),
                      ),
                      const SizedBox(height: 10),

                      // Lencana status hijau "Pendaftaran Dibuka"
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: _semGreenSoft,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 7,
                              height: 7,
                              decoration: const BoxDecoration(
                                color: _semGreen,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                statusText,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF15803D),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Tautan "Pilih acara >" di pojok kanan bawah kartu
            const Align(
              alignment: Alignment.centerRight,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Pilih acara',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.bold,
                      color: _semPurplePrimary,
                    ),
                  ),
                  SizedBox(width: 2),
                  Icon(
                    Icons.chevron_right_rounded,
                    size: 18,
                    color: _semPurplePrimary,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// ===========================================================================
/// 2. HALAMAN LANGKAH 1 DARI 2 - PILIH TIKET
/// ===========================================================================
class Soal3PilihTiketPage extends StatelessWidget {
  const Soal3PilihTiketPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _semBgLavender,
      body: Column(
        children: [
          // Header Langkah 1 dari 2 beserta progress indicator 50%
          const _SeminarStepHeader(
            stepTitle: 'Langkah 1 dari 2',
            progress: 0.5,
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Kartu judul langkah "Pilih Tiket"
                  _buildStepIntroCard(
                    icon: Icons.confirmation_number_rounded,
                    title: 'Pilih Tiket',
                    subtitle: 'Periksa acara pilihanmu sebelum melanjutkan.',
                  ),
                  const SizedBox(height: 16),

                  // Kartu ringkasan acara yang dipilih
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEEEAFF),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: _semBorderLavender),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [_semPurplePrimary, _semPurpleLight],
                            ),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Icon(
                            Icons.laptop_chromebook_rounded,
                            color: Colors.white,
                            size: 28,
                          ),
                        ),
                        const SizedBox(width: 14),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'ACARA DIPILIH',
                                style: TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.bold,
                                  color: _semPurplePrimary,
                                  letterSpacing: 0.6,
                                ),
                              ),
                              SizedBox(height: 3),
                              Text(
                                'Seminar AI untuk Pemula',
                                style: TextStyle(
                                  fontSize: 15.5,
                                  fontWeight: FontWeight.bold,
                                  color: _semTextDark,
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                '12 Desember 2026 • Auditorium UISI',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: _semTextGrey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Judul bagian Pilih Jenis Tiket
                  const Text(
                    'Pilih Jenis Tiket',
                    style: TextStyle(
                      fontSize: 16.5,
                      fontWeight: FontWeight.bold,
                      color: _semTextDark,
                    ),
                  ),
                  const SizedBox(height: 3),
                  const Text(
                    'Tiket yang tersedia untuk acara ini.',
                    style: TextStyle(
                      fontSize: 12.5,
                      color: _semTextGrey,
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Pilihan 1: Tiket Reguler (Terpilih)
                  _buildTicketOptionCard(
                    title: 'Tiket Reguler',
                    description: 'Akses mengikuti seminar secara penuh',
                    priceBadge: 'Gratis',
                    priceBadgeBg: _semGreenSoft,
                    priceBadgeColor: const Color(0xFF15803D),
                    isSelected: true,
                  ),
                  const SizedBox(height: 12),

                  // Pilihan 2: Tiket VIP & Sertifikat
                  _buildTicketOptionCard(
                    title: 'Tiket VIP & Sertifikat',
                    description: 'Akses seminar, materi & e-sertifikat',
                    priceBadge: 'Rp 25.000',
                    priceBadgeBg: const Color(0xFFEDE9FE),
                    priceBadgeColor: _semPurplePrimary,
                    isSelected: false,
                  ),
                  const SizedBox(height: 14),

                  // Kartu info tambahan status tiket (sesuai referensi PDF)
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFFBEB),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFFDE68A)),
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.local_activity_rounded,
                          color: Color(0xFFD97706),
                          size: 24,
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Tiket Reguler tersedia',
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.bold,
                                  color: _semTextDark,
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                'Biaya pendaftaran Rp 0',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: _semTextGrey,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.info_outline_rounded,
                          color: _semPurplePrimary,
                          size: 20,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 26),

                  // Tombol Batal dan Lanjut
                  Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 48,
                          child: ElevatedButton(
                            onPressed: () => Navigator.pop(context),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: _semPurplePrimary,
                              elevation: 0,
                              side: const BorderSide(
                                color: _semPurplePrimary,
                                width: 1.4,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(24),
                              ),
                            ),
                            child: const FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                'Batal',
                                style: TextStyle(
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        flex: 2,
                        child: SizedBox(
                          height: 48,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const Soal3PeriksaDataPage(),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _semPurplePrimary,
                              foregroundColor: Colors.white,
                              elevation: 3,
                              shadowColor:
                                  _semPurplePrimary.withValues(alpha: 0.35),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(24),
                              ),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Lanjut',
                                  style: TextStyle(
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(width: 6),
                                Icon(Icons.arrow_forward_rounded, size: 18),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Keterangan langkah di bagian bawah
                  const Center(
                    child: Text(
                      'Langkah 1 • Pilih Tiket',
                      style: TextStyle(
                        fontSize: 12,
                        color: _semTextGrey,
                      ),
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

  /// Kartu pilihan tiket (Reguler / VIP)
  Widget _buildTicketOptionCard({
    required String title,
    required String description,
    required String priceBadge,
    required Color priceBadgeBg,
    required Color priceBadgeColor,
    required bool isSelected,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isSelected ? _semPurplePrimary : _semBorderLavender,
          width: isSelected ? 1.8 : 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: _semPurplePrimary.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFFEDE9FE),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.confirmation_number_outlined,
              color: _semPurplePrimary,
              size: 24,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.bold,
                    color: _semTextDark,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 12,
                    color: _semTextGrey,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: priceBadgeBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  priceBadge,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.bold,
                    color: priceBadgeColor,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Icon(
                isSelected
                    ? Icons.check_circle_rounded
                    : Icons.radio_button_unchecked_rounded,
                color: isSelected ? _semPurplePrimary : const Color(0xFFC4B5FD),
                size: 22,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// ===========================================================================
/// 3. HALAMAN LANGKAH 2 DARI 2 - PERIKSA DATA
/// ===========================================================================
class Soal3PeriksaDataPage extends StatelessWidget {
  const Soal3PeriksaDataPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _semBgLavender,
      body: Column(
        children: [
          // Header Langkah 2 dari 2 beserta progress indicator 100%
          const _SeminarStepHeader(
            stepTitle: 'Langkah 2 dari 2',
            progress: 1.0,
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Kartu judul langkah "Periksa Data"
                  _buildStepIntroCard(
                    icon: Icons.fact_check_rounded,
                    title: 'Periksa Data',
                    subtitle: 'Pastikan data dirimu sudah benar.',
                  ),
                  const SizedBox(height: 20),

                  // Judul bagian Ringkasan Pendaftaran
                  const Text(
                    'Ringkasan Pendaftaran',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: _semTextDark,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Kartu Ringkasan Seminar, Tiket, dan Data Peserta Statis
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: _semBorderLavender),
                      boxShadow: [
                        BoxShadow(
                          color: _semPurplePrimary.withValues(alpha: 0.06),
                          blurRadius: 14,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Informasi seminar dan jenis tiket
                        Row(
                          children: [
                            Container(
                              width: 56,
                              height: 56,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [_semPurplePrimary, _semPurpleLight],
                                ),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: const Icon(
                                Icons.laptop_chromebook_rounded,
                                color: Colors.white,
                                size: 30,
                              ),
                            ),
                            const SizedBox(width: 14),
                            const Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Acara yang dipilih',
                                    style: TextStyle(
                                      fontSize: 11.5,
                                      color: _semTextGrey,
                                    ),
                                  ),
                                  Text(
                                    'Seminar AI untuk Pemula',
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      color: _semTextDark,
                                    ),
                                  ),
                                  SizedBox(height: 6),
                                  Text(
                                    'Jenis Tiket',
                                    style: TextStyle(
                                      fontSize: 11.5,
                                      color: _semTextGrey,
                                    ),
                                  ),
                                  Text(
                                    'Reguler (Gratis)',
                                    style: TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.bold,
                                      color: _semPurplePrimary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 14),
                          child: Divider(
                            height: 1,
                            color: Color(0xFFEDE9FE),
                          ),
                        ),

                        // Informasi data peserta berupa tampilan statis
                        const Text(
                          'Data Peserta',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: _semTextDark,
                          ),
                        ),
                        const SizedBox(height: 8),
                        _buildParticipantRow('Nama Lengkap', 'Ahmad Fauzan'),
                        const SizedBox(height: 6),
                        _buildParticipantRow('NIM', '3012310001'),
                        const SizedBox(height: 6),
                        _buildParticipantRow('Program Studi', 'Informatika'),
                        const SizedBox(height: 6),
                        _buildParticipantRow(
                            'Email', 'ahmad.fauzan@uisi.ac.id'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Banner hijau "Data sudah diperiksa"
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: _semGreenSoft,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFC3F0D2)),
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.check_circle_rounded,
                          color: _semGreen,
                          size: 26,
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Data sudah diperiksa',
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF166534),
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                'Pendaftaran siap dikonfirmasi',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF2B6F46),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Tombol Kembali dan Daftar
                  Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 48,
                          child: ElevatedButton(
                            onPressed: () => Navigator.pop(context),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: _semPurplePrimary,
                              elevation: 0,
                              side: const BorderSide(
                                color: _semPurplePrimary,
                                width: 1.4,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(24),
                              ),
                            ),
                            child: const FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                'Kembali',
                                style: TextStyle(
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        flex: 2,
                        child: SizedBox(
                          height: 48,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      const Soal3PendaftaranBerhasilPage(),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _semPurplePrimary,
                              foregroundColor: Colors.white,
                              elevation: 3,
                              shadowColor:
                                  _semPurplePrimary.withValues(alpha: 0.35),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(24),
                              ),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Daftar',
                                  style: TextStyle(
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(width: 6),
                                Icon(Icons.arrow_forward_rounded, size: 18),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Dekorasi lingkaran centang lembut di bagian bawah
                  Center(
                    child: Container(
                      width: 54,
                      height: 54,
                      decoration: const BoxDecoration(
                        color: Color(0xFFECE8FF),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.verified_rounded,
                        color: _semPurplePrimary,
                        size: 28,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  const Center(
                    child: Text(
                      'Langkah 2 • Konfirmasi',
                      style: TextStyle(
                        fontSize: 12,
                        color: _semTextGrey,
                      ),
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

  /// Baris label dan nilai data peserta statis
  Widget _buildParticipantRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12.5,
            color: _semTextGrey,
          ),
        ),
        const SizedBox(width: 12),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: _semTextDark,
            ),
          ),
        ),
      ],
    );
  }
}

/// ===========================================================================
/// 4. HALAMAN PENDAFTARAN BERHASIL
/// ===========================================================================
class Soal3PendaftaranBerhasilPage extends StatelessWidget {
  const Soal3PendaftaranBerhasilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        // Background kombinasi putih dan lavender lembut
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white,
              Color(0xFFF8F6FF),
              Color(0xFFEEEAFF),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
            child: Column(
              children: [
                const SizedBox(height: 16),

                // Ilustrasi lingkaran hijau dengan tanda centang
                _buildSuccessCheckIllustration(),
                const SizedBox(height: 24),

                // Judul Pendaftaran Berhasil
                const Text(
                  'Pendaftaran Berhasil',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: _semTextDark,
                  ),
                ),
                const SizedBox(height: 8),

                // Informasi singkat keberhasilan pendaftaran
                const Text(
                  'Selamat! Pendaftaran seminar kamu\ntelah berhasil diselesaikan.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13.5,
                    color: _semTextGrey,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 26),

                // Kartu informasi seminar yang diikuti
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: _semBorderLavender),
                    boxShadow: [
                      BoxShadow(
                        color: _semPurplePrimary.withValues(alpha: 0.08),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(
                              color: const Color(0xFFEDE9FE),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const Icon(
                              Icons.calendar_month_rounded,
                              color: _semPurplePrimary,
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 14),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'ACARA TERDAFTAR',
                                  style: TextStyle(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.bold,
                                    color: _semPurplePrimary,
                                    letterSpacing: 0.6,
                                  ),
                                ),
                                SizedBox(height: 3),
                                Text(
                                  'Seminar AI untuk Pemula',
                                  style: TextStyle(
                                    fontSize: 15.5,
                                    fontWeight: FontWeight.bold,
                                    color: _semTextDark,
                                  ),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  'Tiket Reguler • 12 Des 2026',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: _semTextGrey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),

                      // Tombol Lihat Detail di dalam kartu acara
                      OutlinedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const Soal3PeriksaDataPage(),
                            ),
                          );
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: _semPurplePrimary,
                          side: const BorderSide(color: _semBorderLavender),
                          backgroundColor: _semBgLavender,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 8,
                          ),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Lihat Detail',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(width: 4),
                            Icon(Icons.chevron_right_rounded, size: 18),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Tombol Ke Beranda
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const Soal3Page()),
                      );
                    },
                    icon: const Icon(Icons.check_rounded, size: 20),
                    label: const Text(
                      'Ke Beranda',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _semPurplePrimary,
                      foregroundColor: Colors.white,
                      elevation: 3,
                      shadowColor: _semPurplePrimary.withValues(alpha: 0.35),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 18),

                // Kartu Info Penting
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEDE9FE),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.lightbulb_rounded,
                        color: Color(0xFFF59E0B),
                        size: 26,
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Info Penting',
                              style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.bold,
                                color: _semTextDark,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'Tiket dan informasi acara telah dikirim ke email kamu.',
                              style: TextStyle(
                                fontSize: 12,
                                color: _semTextGrey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Informasi acara lainnya
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Acara Lainnya',
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.bold,
                      color: _semTextDark,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const Soal3PilihTiketPage(),
                      ),
                    );
                  },
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: _semBorderLavender),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: const Color(0xFFE0E7FF),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.laptop_mac_rounded,
                            color: _semPurplePrimary,
                            size: 21,
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Workshop Flutter',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: _semTextDark,
                                ),
                              ),
                              Text(
                                '19 Des 2026 • Pendaftaran Dibuka',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: _semTextGrey,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.chevron_right_rounded,
                          color: _semPurplePrimary,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Ilustrasi lingkaran hijau dengan tanda centang dan aksen konfeti kecil
  Widget _buildSuccessCheckIllustration() {
    return SizedBox(
      width: 136,
      height: 120,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Lingkaran luar hijau transparan lembut
          Container(
            width: 108,
            height: 108,
            decoration: BoxDecoration(
              color: _semGreen.withValues(alpha: 0.14),
              shape: BoxShape.circle,
            ),
          ),
          // Lingkaran hijau utama dengan tanda centang putih
          Container(
            width: 78,
            height: 78,
            decoration: BoxDecoration(
              color: _semGreen,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: _semGreen.withValues(alpha: 0.35),
                  blurRadius: 16,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: const Icon(
              Icons.check_rounded,
              color: Colors.white,
              size: 46,
            ),
          ),
          // Titik aksen konfeti warna-warni di sekitar lingkaran
          const Positioned(
            top: 10,
            left: 14,
            child: CircleAvatar(radius: 4, backgroundColor: Color(0xFFF59E0B)),
          ),
          const Positioned(
            top: 16,
            right: 12,
            child: CircleAvatar(radius: 3.5, backgroundColor: _semPurpleLight),
          ),
          const Positioned(
            bottom: 14,
            left: 18,
            child: CircleAvatar(radius: 3.5, backgroundColor: Color(0xFF38BDF8)),
          ),
          const Positioned(
            bottom: 12,
            right: 16,
            child: CircleAvatar(radius: 4, backgroundColor: Color(0xFFFB7185)),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// KOMPONEN BERSAMA UNTUK HALAMAN LANGKAH PENDAFTARAN SOAL 3
// ============================================================================

/// Header ungu dengan progress indicator untuk Langkah 1 dan Langkah 2
class _SeminarStepHeader extends StatelessWidget {
  const _SeminarStepHeader({
    required this.stepTitle,
    required this.progress,
  });

  final String stepTitle;
  final double progress;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [_semPurpleDark, _semPurplePrimary, _semPurpleLight],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 18),
          child: Column(
            children: [
              Row(
                children: [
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
                  Expanded(
                    child: Text(
                      stepTitle,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16.5,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check_rounded,
                      color: Colors.white,
                      size: 19,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              // Progress indicator bar
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 6,
                  backgroundColor: Colors.white.withValues(alpha: 0.25),
                  valueColor:
                      const AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Kartu judul pengantar langkah (Pilih Tiket / Periksa Data)
Widget _buildStepIntroCard({
  required IconData icon,
  required String title,
  required String subtitle,
}) {
  return Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: _semBorderLavender),
      boxShadow: [
        BoxShadow(
          color: _semPurplePrimary.withValues(alpha: 0.05),
          blurRadius: 12,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: const Color(0xFFEDE9FE),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: _semPurplePrimary, size: 22),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: _semTextDark,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 12,
                  color: _semTextGrey,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
