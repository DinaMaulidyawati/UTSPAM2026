import 'package:flutter/material.dart';

// ============================================================================
// SOAL 1 - APLIKASI PEMESANAN SAYUR (WARUNG MBAK UYANG)
// Referensi Desain: PDF Halaman 3
// Dominasi warna: Biru kehijauan (Teal), Putih, dan aksen warna sayur segar.
// ============================================================================

// Palet warna konsisten untuk seluruh tampilan Soal 1
const Color _tealPrimary = Color(0xFF0E8293);
const Color _tealDark = Color(0xFF0A6674);
const Color _tealLight = Color(0xFF1599AC);
const Color _tealMuted = Color(0xFF8ABEC7);
const Color _bgSoft = Color(0xFFF3F8F9);
const Color _textDark = Color(0xFF1F2D36);
const Color _textGrey = Color(0xFF7B8E97);

/// ===========================================================================
/// 1. HALAMAN BERANDA - APLIKASI PEMESANAN SAYUR
/// ===========================================================================
class Soal1Page extends StatelessWidget {
  const Soal1Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgSoft,
      body: Container(
        // Gradasi lembut di bagian atas menyerupai referensi PDF halaman 3
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFD9EEF1),
              Color(0xFFF3F8F9),
              Color(0xFFF7FAFB),
            ],
            stops: [0.0, 0.28, 1.0],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Bagian Header: tombol kembali ke menu utama, foto profil,
                // ikon notifikasi, dan ikon pencarian
                Row(
                  children: [
                    // Tombol kembali ke menu utama soal
                    InkWell(
                      onTap: () => Navigator.pop(context),
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.06),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.arrow_back_rounded,
                          size: 20,
                          color: _tealPrimary,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),

                    // Ilustrasi foto profil pengguna
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: const Color(0xFFBBE3EA),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.08),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.person_rounded,
                        color: _tealDark,
                        size: 26,
                      ),
                    ),
                    const Spacer(),

                    // Ikon Notifikasi (ketuk untuk melihat preview Keranjang Kosong)
                    _buildHeaderCircleIcon(
                      icon: Icons.notifications_none_rounded,
                      tooltip: 'Keranjang Kosong',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const Soal1KeranjangKosongPage(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(width: 10),

                    // Ikon Pencarian (ketuk untuk melihat preview Keranjang Terisi)
                    _buildHeaderCircleIcon(
                      icon: Icons.search_rounded,
                      tooltip: 'Lihat Keranjang',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const Soal1KeranjangTerisiPage(),
                          ),
                        );
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // Banner Promosi "Warung Mbak Uyang"
                _buildPromoBanner(context),

                const SizedBox(height: 24),

                // Judul Bagian Daftar Produk Sayuran
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Expanded(
                      child: Text(
                        'Sayuran Tersedia',
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: _textDark,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const Soal1KeranjangTerisiPage(),
                          ),
                        );
                      },
                      style: TextButton.styleFrom(
                        foregroundColor: _textGrey,
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: const Text(
                        'Lihat Semua',
                        style: TextStyle(fontSize: 13),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // Daftar Kartu Produk Sayuran
                _buildVegetableCard(
                  context: context,
                  name: 'Bayam Segar',
                  price: 'Rp. 6.000 / ikat',
                  rating: '4.9',
                  description: 'Panen pagi organik',
                  icon: Icons.eco_rounded,
                  iconColor: const Color(0xFF2E7D32),
                  bgColor: const Color(0xFFE8F5E9),
                ),
                const SizedBox(height: 12),

                _buildVegetableCard(
                  context: context,
                  name: 'Wortel Organik',
                  price: 'Rp. 12.000 / kg',
                  rating: '4.8',
                  description: 'Manis & renyah',
                  icon: Icons.spa_rounded,
                  iconColor: const Color(0xFFEF6C00),
                  bgColor: const Color(0xFFFFF3E0),
                ),
                const SizedBox(height: 12),

                _buildVegetableCard(
                  context: context,
                  name: 'Brokoli Hijau',
                  price: 'Rp. 15.000 / bonggol',
                  rating: '4.9',
                  description: 'Bebas pestisida',
                  icon: Icons.park_rounded,
                  iconColor: const Color(0xFF1B5E20),
                  bgColor: const Color(0xFFE0F2F1),
                ),
                const SizedBox(height: 12),

                _buildVegetableCard(
                  context: context,
                  name: 'Tomat Merah',
                  price: 'Rp. 10.000 / kg',
                  rating: '4.7',
                  description: 'Dipetik langsung',
                  icon: Icons.local_florist_rounded,
                  iconColor: const Color(0xFFD32F2F),
                  bgColor: const Color(0xFFFFEBEE),
                ),
                const SizedBox(height: 12),

                _buildVegetableCard(
                  context: context,
                  name: 'Kangkung Segar',
                  price: 'Rp. 5.000 / ikat',
                  rating: '4.8',
                  description: 'Daun muda pilihan',
                  icon: Icons.grass_rounded,
                  iconColor: const Color(0xFF388E3C),
                  bgColor: const Color(0xFFF1F8E9),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Widget pembantu untuk tombol ikon bundar di bagian header
  Widget _buildHeaderCircleIcon({
    required IconData icon,
    required String tooltip,
    required VoidCallback onTap,
  }) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.06),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Icon(icon, color: _textDark, size: 21),
        ),
      ),
    );
  }

  /// Widget pembantu untuk banner promosi "Warung Mbak Uyang"
  Widget _buildPromoBanner(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [_tealDark, _tealPrimary, _tealLight],
        ),
        boxShadow: [
          BoxShadow(
            color: _tealPrimary.withValues(alpha: 0.28),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          // Teks judul warung dan tombol aksi
          Expanded(
            flex: 6,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Warung\nMbak Uyang',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Sayur segar langsung dari kebun',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white.withValues(alpha: 0.85),
                  ),
                ),
                const SizedBox(height: 14),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const Soal1KeranjangKosongPage(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: _tealDark,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    minimumSize: Size.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: const FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      'Belanja Sekarang',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),

          // Ilustrasi kios warung sederhana menggunakan widget Flutter
          Expanded(
            flex: 4,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: _buildWarungIllustration(),
            ),
          ),
        ],
      ),
    );
  }

  /// Ilustrasi kios/warung sayur bergaya flat seperti referensi PDF halaman 3
  Widget _buildWarungIllustration() {
    return Container(
      width: 102,
      height: 108,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Atap tenda bergaris biru-putih
          SizedBox(
            width: 84,
            height: 22,
            child: Row(
              children: List.generate(5, (index) {
                return Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: index.isEven
                          ? Colors.white
                          : const Color(0xFF7FD4E0),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(4),
                        topRight: Radius.circular(4),
                        bottomLeft: Radius.circular(8),
                        bottomRight: Radius.circular(8),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
          // Bagian etalase warung
          Container(
            width: 78,
            height: 44,
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
            decoration: const BoxDecoration(
              color: Color(0xFFEAF7F9),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: const [
                Icon(Icons.eco_rounded, size: 18, color: Color(0xFF2E7D32)),
                Icon(Icons.spa_rounded, size: 18, color: Color(0xFFEF6C00)),
                Icon(Icons.local_florist_rounded,
                    size: 18, color: Color(0xFFD32F2F)),
              ],
            ),
          ),
          // Meja bawah warung
          Container(
            width: 84,
            height: 18,
            decoration: const BoxDecoration(
              color: Color(0xFFD1B38A),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(8),
                bottomRight: Radius.circular(8),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Kartu produk sayuran sesuai tata letak kartu referensi PDF halaman 3
  Widget _buildVegetableCard({
    required BuildContext context,
    required String name,
    required String price,
    required String rating,
    required String description,
    required IconData icon,
    required Color iconColor,
    required Color bgColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              // Gambar/ilustrasi produk sayuran
              _VegetableAvatar(
                icon: icon,
                iconColor: iconColor,
                bgColor: bgColor,
                size: 54,
              ),
              const SizedBox(width: 14),

              // Nama produk dan harga
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: _textDark,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      price,
                      style: const TextStyle(
                        fontSize: 13,
                        color: _textGrey,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

              // Ikon menu titik tiga
              const Icon(
                Icons.more_vert_rounded,
                color: _textGrey,
                size: 20,
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Baris bawah: rating, keterangan singkat, dan tombol keranjang
          Row(
            children: [
              const Icon(
                Icons.star_rounded,
                color: Color(0xFFFFB300),
                size: 18,
              ),
              const SizedBox(width: 4),
              Text(
                rating,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: _textDark,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  description,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    color: _textGrey,
                  ),
                ),
              ),

              // Tombol tambah ke keranjang -> buka Halaman Keranjang Terisi
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const Soal1KeranjangTerisiPage(),
                    ),
                  );
                },
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEAF5F7),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.add_shopping_cart_rounded,
                    color: _tealPrimary,
                    size: 19,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// ===========================================================================
/// 2. HALAMAN KERANJANG KOSONG
/// ===========================================================================
class Soal1KeranjangKosongPage extends StatelessWidget {
  const Soal1KeranjangKosongPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgSoft,
      body: Column(
        children: [
          // Panel dominan berwarna teal di bagian atas
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [_tealDark, _tealPrimary],
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(32),
                  bottomRight: Radius.circular(32),
                ),
              ),
              child: SafeArea(
                bottom: false,
                child: Column(
                  children: [
                    // Header Pesanan dengan tombol kembali
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 14,
                      ),
                      child: Row(
                        children: [
                          InkWell(
                            onTap: () => Navigator.pop(context),
                            borderRadius: BorderRadius.circular(20),
                            child: Container(
                              width: 38,
                              height: 38,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.arrow_back_rounded,
                                color: _tealPrimary,
                                size: 20,
                              ),
                            ),
                          ),
                          const Expanded(
                            child: Text(
                              'Pesanan',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(width: 38),
                        ],
                      ),
                    ),

                    // Ilustrasi keranjang kosong dan teks penjelasan di tengah
                    Expanded(
                      child: Center(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(horizontal: 32),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // Ilustrasi keranjang belanja
                              Container(
                                width: 132,
                                height: 132,
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.14),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.shopping_basket_rounded,
                                  size: 74,
                                  color: Color(0xFFB3E5EC),
                                ),
                              ),
                              const SizedBox(height: 24),
                              const Text(
                                'Keranjang masih kosong',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 19,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Yuk, tambahkan sayuran segar favoritmu dari Warung Mbak Uyang',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.white.withValues(alpha: 0.82),
                                  height: 1.4,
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

          // Bagian bawah: Total Biaya & Tombol Bayar Sekarang
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 28),
            child: Column(
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        'Total Biaya',
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: _textDark,
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    Text(
                      'Rp. 0',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: _textDark,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Keranjang masih kosong. Pilih sayuran terlebih dahulu.',
                          ),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _tealMuted,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                    child: const Text(
                      'Bayar Sekarang',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// ===========================================================================
/// 3. HALAMAN KERANJANG TERISI
/// ===========================================================================
class Soal1KeranjangTerisiPage extends StatelessWidget {
  const Soal1KeranjangTerisiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgSoft,
      body: Column(
        children: [
          // Panel dominan berwarna teal yang berisi daftar pesanan
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [_tealDark, _tealPrimary],
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(32),
                  bottomRight: Radius.circular(32),
                ),
              ),
              child: SafeArea(
                bottom: false,
                child: Column(
                  children: [
                    // Header Pesanan dengan tombol kembali dan pintasan kosongkan
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 14,
                      ),
                      child: Row(
                        children: [
                          InkWell(
                            onTap: () => Navigator.pop(context),
                            borderRadius: BorderRadius.circular(20),
                            child: Container(
                              width: 38,
                              height: 38,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.arrow_back_rounded,
                                color: _tealPrimary,
                                size: 20,
                              ),
                            ),
                          ),
                          const Expanded(
                            child: Text(
                              'Pesanan',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          // Pintasan menuju tampilan Keranjang Kosong
                          Tooltip(
                            message: 'Preview Keranjang Kosong',
                            child: InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        const Soal1KeranjangKosongPage(),
                                  ),
                                );
                              },
                              borderRadius: BorderRadius.circular(20),
                              child: Container(
                                width: 38,
                                height: 38,
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.18),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.delete_outline_rounded,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Daftar produk yang dipilih di dalam keranjang
                    Expanded(
                      child: ListView(
                        padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                        children: [
                          _buildCartItemCard(
                            name: 'Bayam Segar',
                            price: 'Rp. 6.000',
                            quantity: '1',
                            icon: Icons.eco_rounded,
                            iconColor: const Color(0xFF2E7D32),
                            bgColor: const Color(0xFFE8F5E9),
                          ),
                          const SizedBox(height: 14),
                          _buildCartItemCard(
                            name: 'Wortel Organik',
                            price: 'Rp. 12.000',
                            quantity: '1',
                            icon: Icons.spa_rounded,
                            iconColor: const Color(0xFFEF6C00),
                            bgColor: const Color(0xFFFFF3E0),
                          ),
                          const SizedBox(height: 14),
                          _buildCartItemCard(
                            name: 'Brokoli Hijau',
                            price: 'Rp. 15.000',
                            quantity: '1',
                            icon: Icons.park_rounded,
                            iconColor: const Color(0xFF1B5E20),
                            bgColor: const Color(0xFFE0F2F1),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Bagian bawah: Total Biaya & Tombol Bayar Sekarang
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 28),
            child: Column(
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        'Total Biaya',
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: _textDark,
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    Text(
                      'Rp. 33.000',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: _textDark,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const Soal1PembayaranBerhasilPage(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _tealPrimary,
                      foregroundColor: Colors.white,
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                    child: const Text(
                      'Bayar Sekarang',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Kartu item produk di dalam keranjang terisi
  Widget _buildCartItemCard({
    required String name,
    required String price,
    required String quantity,
    required IconData icon,
    required Color iconColor,
    required Color bgColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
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
          // Gambar/ilustrasi produk
          _VegetableAvatar(
            icon: icon,
            iconColor: iconColor,
            bgColor: bgColor,
            size: 56,
          ),
          const SizedBox(width: 14),

          // Nama dan harga produk
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: _textDark,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  price,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: _textDark,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),

          // Tampilan jumlah item (- 1 +)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFF3F8F9),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFDCE9EC)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.remove, size: 15, color: _textDark),
                const SizedBox(width: 10),
                Text(
                  quantity,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: _textDark,
                  ),
                ),
                const SizedBox(width: 10),
                const Icon(Icons.add, size: 15, color: _tealPrimary),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// ===========================================================================
/// 4. HALAMAN PEMBAYARAN BERHASIL
/// ===========================================================================
class Soal1PembayaranBerhasilPage extends StatelessWidget {
  const Soal1PembayaranBerhasilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        // Background putih dengan sentuhan gradasi teal lembut di bagian atas
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFD6ECEF),
              Color(0xFFF4FAFB),
              Colors.white,
            ],
            stops: [0.0, 0.45, 0.75],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 26, vertical: 20),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight - 40,
                  ),
                  child: IntrinsicHeight(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Spacer(flex: 2),

                        // Ilustrasi struk pembayaran dengan badge centang di tengah
                        Center(
                          child: _buildReceiptSuccessIllustration(),
                        ),

                        const SizedBox(height: 24),
                        const Spacer(flex: 1),

                        // Tulisan Pembayaran Berhasil
                        const Text(
                          'Pembayaran',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: _textDark,
                            height: 1.15,
                          ),
                        ),
                        const Text(
                          'Berhasil',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: _tealPrimary,
                            height: 1.15,
                          ),
                        ),
                        const SizedBox(height: 10),

                        // Informasi total pembayaran dan jumlah item
                        const Text(
                          'Total bayar : Rp 33.000 (3 Item)',
                          style: TextStyle(
                            fontSize: 14,
                            color: _textGrey,
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        const SizedBox(height: 32),

                        // Tombol Kembali ke halaman sebelumnya / Beranda
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: _textDark,
                              elevation: 2,
                              shadowColor: Colors.black.withValues(alpha: 0.12),
                              side: const BorderSide(color: Color(0xFFE3EEF0)),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                            ),
                            child: const Text(
                              'Kembali',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),

                        // Tombol Lihat Ringkasan Order
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      const Soal1KeranjangTerisiPage(),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _tealPrimary,
                              foregroundColor: Colors.white,
                              elevation: 2,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                            ),
                            child: const Text(
                              'Lihat Ringkasan Order',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  /// Ilustrasi struk pembayaran putih dengan ikon centang teal
  Widget _buildReceiptSuccessIllustration() {
    return SizedBox(
      width: 170,
      height: 175,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Kartu struk putih
          Container(
            width: 122,
            height: 150,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 22),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: _tealPrimary.withValues(alpha: 0.16),
                  blurRadius: 24,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildReceiptLine(width: 78, color: const Color(0xFFB3DFE6)),
                const SizedBox(height: 12),
                _buildReceiptLine(width: 60, color: const Color(0xFFD4EEF2)),
                const SizedBox(height: 12),
                _buildReceiptLine(width: 72, color: const Color(0xFFD4EEF2)),
                const SizedBox(height: 12),
                _buildReceiptLine(width: 48, color: const Color(0xFFD4EEF2)),
                const Spacer(),
                _buildReceiptLine(width: 66, color: const Color(0xFFB3DFE6)),
              ],
            ),
          ),

          // Badge lingkaran teal dengan tanda centang di kanan bawah
          Positioned(
            right: 8,
            bottom: 12,
            child: Container(
              width: 62,
              height: 62,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [_tealLight, _tealPrimary],
                ),
                border: Border.all(color: Colors.white, width: 4),
                boxShadow: [
                  BoxShadow(
                    color: _tealPrimary.withValues(alpha: 0.35),
                    blurRadius: 14,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: const Icon(
                Icons.check_rounded,
                color: Colors.white,
                size: 34,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReceiptLine({required double width, required Color color}) {
    return Container(
      width: width,
      height: 8,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(6),
      ),
    );
  }
}

/// Widget pembantu untuk menampilkan ikon/ilustrasi sayuran berbentuk lingkaran
class _VegetableAvatar extends StatelessWidget {
  const _VegetableAvatar({
    required this.icon,
    required this.iconColor,
    required this.bgColor,
    required this.size,
  });

  final IconData icon;
  final Color iconColor;
  final Color bgColor;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: bgColor,
        shape: BoxShape.circle,
        border: Border.all(
          color: iconColor.withValues(alpha: 0.18),
          width: 1.5,
        ),
      ),
      child: Icon(
        icon,
        color: iconColor,
        size: size * 0.54,
      ),
    );
  }
}
