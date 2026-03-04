import 'package:flutter/material.dart';

// ─────────────────────────────────────────
// DATA MODEL ARTIKEL
// ─────────────────────────────────────────
class _Artikel {
  final String kategori;
  final String judul;
  final String ringkasan;
  final String tanggal;
  final int views;

  const _Artikel({
    required this.kategori,
    required this.judul,
    required this.ringkasan,
    required this.tanggal,
    required this.views,
  });
}

// ─────────────────────────────────────────
// DATA HARDCODE 5 ARTIKEL
// ─────────────────────────────────────────
const List<_Artikel> _artikelList = [
  _Artikel(
    kategori: 'Berita',
    judul: 'Masjid Raya Sheikh Zayed Solo Terima Kunjungan Delegasi OKI',
    ringkasan:
        'Delegasi dari 15 negara anggota OKI mengunjungi Masjid Raya Sheikh Zayed untuk mempelajari arsitektur dan manajemen masjid modern.',
    tanggal: '28 Feb 2026',
    views: 1240,
  ),
  _Artikel(
    kategori: 'Pengumuman',
    judul: 'Jadwal Imsakiyah Ramadan 1447 H Wilayah Solo dan Sekitarnya',
    ringkasan:
        'Panitia Ramadan Masjid Raya Sheikh Zayed telah merilis jadwal imsakiyah resmi untuk wilayah Solo, Sukoharjo, dan Karanganyar.',
    tanggal: '27 Feb 2026',
    views: 3520,
  ),
  _Artikel(
    kategori: 'Kajian',
    judul: 'Kajian Kitab Riyadhus Shalihin Bersama Ustaz Abdullah Taslim',
    ringkasan:
        'Kajian rutin mingguan membahas bab keutamaan sabar dan syukur dalam kehidupan sehari-hari, terbuka untuk umum tanpa pendaftaran.',
    tanggal: '25 Feb 2026',
    views: 870,
  ),
  _Artikel(
    kategori: 'Berita',
    judul: 'Renovasi Taman Masjid Raya Sheikh Zayed Resmi Selesai',
    ringkasan:
        'Proyek renovasi taman seluas 2 hektar di sekitar kompleks masjid telah rampung dan dibuka kembali untuk pengunjung mulai pekan ini.',
    tanggal: '23 Feb 2026',
    views: 654,
  ),
  _Artikel(
    kategori: 'Kajian',
    judul: 'Daurah Intensif Tahsin Al-Qur\'an Metode Yanbu\'a untuk Pemula',
    ringkasan:
        'Program daurah selama 7 hari khusus bagi pemula yang ingin memperbaiki bacaan Al-Qur\'an dengan metode terpercaya dan bersertifikat.',
    tanggal: '20 Feb 2026',
    views: 2100,
  ),
];

// ─────────────────────────────────────────
// KONSTANTA WARNA
// ─────────────────────────────────────────
const Color _navy = Color(0xFF1a5276);
const Color _gold = Color(0xFFD4AC0D);
const Color _grey = Color(0xFF9e9e9e);
const Color _greyLight = Color(0xFFF0F0F0);

// ─────────────────────────────────────────
// MAIN SCREEN (StatefulWidget untuk state tab)
// ─────────────────────────────────────────
class InformasiScreen extends StatefulWidget {
  const InformasiScreen({super.key});

  @override
  State<InformasiScreen> createState() => _InformasiScreenState();
}

class _InformasiScreenState extends State<InformasiScreen> {
  // State tab aktif (0: Semua, 1: Berita, 2: Pengumuman, 3: Kajian)
  int _selectedTab = 0;

  static const List<String> _tabs = ['Semua', 'Berita', 'Pengumuman', 'Kajian'];

  // Filter artikel berdasarkan tab aktif
  List<_Artikel> get _filteredArtikel {
    if (_selectedTab == 0) return _artikelList;
    final kategori = _tabs[_selectedTab];
    return _artikelList.where((a) => a.kategori == kategori).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ─────────────────────────────────────────
      // 1. APP BAR
      // ─────────────────────────────────────────
      appBar: AppBar(
        backgroundColor: _navy,
        elevation: 0,
        title: const Text(
          'Informasi',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 8),
            child: IconButton(
              icon: Icon(Icons.search_rounded, color: Colors.white),
              onPressed: null,
            ),
          ),
        ],
      ),

      // ─────────────────────────────────────────
      // 4. FLOATING FILTER BUTTON
      // ─────────────────────────────────────────
      floatingActionButton: FloatingActionButton.small(
        backgroundColor: _navy,
        onPressed: () {},
        child: const Icon(Icons.filter_list_rounded, color: Colors.white),
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ─────────────────────────────────────────
          // 2. TAB KATEGORI (Chip/Pill Scrollable)
          // ─────────────────────────────────────────
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: List.generate(
                  _tabs.length,
                  (index) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedTab = index),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: _selectedTab == index ? _gold : _greyLight,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          _tabs[index],
                          style: TextStyle(
                            color: _selectedTab == index ? _navy : _grey,
                            fontWeight: _selectedTab == index
                                ? FontWeight.bold
                                : FontWeight.normal,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Divider tipis bawah tab
          const Divider(height: 1, thickness: 1, color: Color(0xFFEEEEEE)),

          // ─────────────────────────────────────────
          // 3. LIST ARTIKEL
          // ─────────────────────────────────────────
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),
              child: Column(
                children: _filteredArtikel.isEmpty
                    ? [
                        const SizedBox(height: 60),
                        const Center(
                          child: Text(
                            'Belum ada artikel di kategori ini.',
                            style: TextStyle(color: _grey),
                          ),
                        ),
                      ]
                    : _filteredArtikel
                        .map(
                          (artikel) => Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: _ArtikelCard(artikel: artikel),
                          ),
                        )
                        .toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────
// WIDGET: Card Artikel Vertikal
// ─────────────────────────────────────────
class _ArtikelCard extends StatelessWidget {
  final _Artikel artikel;

  const _ArtikelCard({required this.artikel});

  // Format angka views (1240 → 1.2rb)
  String _formatViews(int v) {
    if (v >= 1000) return '${(v / 1000).toStringAsFixed(1)}rb';
    return v.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Gambar placeholder
          Container(
            height: 160,
            width: double.infinity,
            color: const Color(0xFFE8E8E8),
            child: const Icon(
              Icons.mosque_rounded,
              size: 56,
              color: Color(0xFFBDBDBD),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Label kategori chip
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: _gold.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: _gold, width: 0.8),
                  ),
                  child: Text(
                    artikel.kategori,
                    style: const TextStyle(
                      color: Color(0xFFB7950B),
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 8),

                // Judul artikel
                Text(
                  artikel.judul,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Color(0xFF1a1a1a),
                  ),
                ),
                const SizedBox(height: 6),

                // Ringkasan
                Text(
                  artikel.ringkasan,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: _grey,
                    fontSize: 12,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 10),

                // Row bawah: tanggal kiri, views kanan
                Row(
                  children: [
                    const Icon(
                      Icons.calendar_today_rounded,
                      size: 13,
                      color: _grey,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      artikel.tanggal,
                      style: const TextStyle(color: _grey, fontSize: 11),
                    ),
                    const Spacer(),
                    const Icon(
                      Icons.remove_red_eye_rounded,
                      size: 13,
                      color: _grey,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      _formatViews(artikel.views),
                      style: const TextStyle(color: _grey, fontSize: 11),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}