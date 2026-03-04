import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

// ─────────────────────────────────────────
// MODEL JADWAL SHOLAT
// ─────────────────────────────────────────
class _JadwalSholat {
  final String nama;
  final String waktu;
  const _JadwalSholat({required this.nama, required this.waktu});
}

// ─────────────────────────────────────────
// BERANDA SCREEN (StatefulWidget untuk fetch API)
// ─────────────────────────────────────────
class BerandaScreen extends StatefulWidget {
  const BerandaScreen({super.key});

  @override
  State<BerandaScreen> createState() => _BerandaScreenState();
}

class _BerandaScreenState extends State<BerandaScreen> {
  // --- State jadwal sholat ---
  List<_JadwalSholat> _jadwalSholat = [];
  bool _isLoading = true;
  String? _errorMessage;

  // --- Data Berita (hardcode) ---
  static const List<Map<String, String>> _berita = [
    {
      'judul': 'Grand Opening Perpustakaan Masjid Raya Sheikh Zayed Solo',
      'tanggal': '28 Feb 2026',
    },
    {
      'judul': 'Kajian Rutin Ahad Pagi Bersama Ustaz Khalid Basalamah',
      'tanggal': '27 Feb 2026',
    },
    {
      'judul': 'Masjid Raya Sheikh Zayed Raih Penghargaan Masjid Terbaik 2025',
      'tanggal': '25 Feb 2026',
    },
  ];

  // --- Data Kegiatan Mendatang (hardcode) ---
  static const List<Map<String, String>> _kegiatan = [
    {
      'tanggal': '05',
      'bulan': 'Mar',
      'nama': 'Tabligh Akbar Menyambut Ramadan',
      'keterangan': '08:00 WIB · Aula Utama Masjid',
    },
    {
      'tanggal': '10',
      'bulan': 'Mar',
      'nama': 'Pelatihan Tahsin Al-Qur\'an untuk Remaja',
      'keterangan': '16:00 WIB · Ruang Kelas Lt. 2',
    },
  ];

  @override
  void initState() {
    super.initState();
    _fetchJadwalSholat();
  }

  // ─────────────────────────────────────────
  // FETCH JADWAL SHOLAT DARI API ALADHAN
  // Format tanggal: DD-MM-YYYY, kota: Surakarta, metode: 11
  // ─────────────────────────────────────────
  Future<void> _fetchJadwalSholat() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      // Format tanggal hari ini: DD-MM-YYYY
      final now = DateTime.now();
      final tanggal =
          '${now.day.toString().padLeft(2, '0')}-'
          '${now.month.toString().padLeft(2, '0')}-'
          '${now.year}';

      final uri = Uri.parse(
        'http://api.aladhan.com/v1/timingsByCity/$tanggal'
        '?city=Surakarta&country=Indonesia&method=11',
      );

      final response =
          await http.get(uri).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body) as Map<String, dynamic>;
        final timings =
            json['data']['timings'] as Map<String, dynamic>;

        // Ambil hanya 5 waktu sholat utama, buang suffix timezone jika ada
        final jadwal = [
          _JadwalSholat(
              nama: 'Subuh', waktu: _bersihkanWaktu(timings['Fajr'])),
          _JadwalSholat(
              nama: 'Dzuhur', waktu: _bersihkanWaktu(timings['Dhuhr'])),
          _JadwalSholat(
              nama: 'Ashar', waktu: _bersihkanWaktu(timings['Asr'])),
          _JadwalSholat(
              nama: 'Maghrib', waktu: _bersihkanWaktu(timings['Maghrib'])),
          _JadwalSholat(
              nama: 'Isya', waktu: _bersihkanWaktu(timings['Isha'])),
        ];

        setState(() {
          _jadwalSholat = jadwal;
          _isLoading = false;
        });
      } else {
        throw Exception('Status: ${response.statusCode}');
      }
    } catch (e) {
      setState(() {
        _errorMessage =
            'Gagal memuat jadwal sholat.\nPastikan internet tersambung.';
        _isLoading = false;
      });
    }
  }

  /// Hapus suffix timezone jika ada, misal "04:23 (WIB)" → "04:23"
  String _bersihkanWaktu(dynamic raw) {
    return raw.toString().split(' ').first.trim();
  }

  @override
  Widget build(BuildContext context) {
    const Color navy = Color(0xFF1a5276);
    const Color gold = Color(0xFFD4AC0D);

    return Scaffold(
      // ─────────────────────────────────────────
      // 1. HEADER / APP BAR
      // ─────────────────────────────────────────
      appBar: AppBar(
        backgroundColor: navy,
        elevation: 0,
        titleSpacing: 12,
        title: const Row(
          children: [
            Icon(Icons.mosque_rounded, color: gold, size: 28),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                'Masjid Raya Sheikh Zayed',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: IconButton(
              icon: const Icon(Icons.notifications_rounded,
                  color: Colors.white),
              onPressed: () {},
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),

            // ─────────────────────────────────────────
            // 2. BANNER WAKTU SHOLAT (Dinamis dari API)
            // ─────────────────────────────────────────
            _buildBannerSholat(),

            const SizedBox(height: 24),

            // ─────────────────────────────────────────
            // 3. SECTION INFORMASI CEPAT (Quick Info)
            // ─────────────────────────────────────────
            const _QuickInfoSection(),

            const SizedBox(height: 24),

            // ─────────────────────────────────────────
            // 4. SECTION BERITA TERBARU
            // ─────────────────────────────────────────
            _SectionHeader(
              title: 'Berita Terbaru',
              onTapLihatSemua: () {},
            ),
            const SizedBox(height: 12),
            ..._berita.map((item) => _BeritaItem(data: item)),

            const SizedBox(height: 24),

            // ─────────────────────────────────────────
            // 5. SECTION KEGIATAN MENDATANG
            // ─────────────────────────────────────────
            const Text(
              'Kegiatan Mendatang',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1a5276),
              ),
            ),
            const SizedBox(height: 12),
            ..._kegiatan.map((item) => _KegiatanItem(data: item)),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────────────
  // BUILDER: Banner Sholat kondisional
  // (Loading skeleton → Error+retry → Data)
  // ─────────────────────────────────────────
  Widget _buildBannerSholat() {
    // Loading state — skeleton shimmer sederhana
    if (_isLoading) {
      return Card(
        elevation: 4,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        clipBehavior: Clip.antiAlias,
        child: Container(
          height: 170,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF1a5276), Color(0xFF2e86c1)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: const Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircularProgressIndicator(
                    color: Colors.white, strokeWidth: 2),
                SizedBox(height: 14),
                Text(
                  'Memuat jadwal sholat...',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
        ),
      );
    }

    // Error state — tampilkan pesan + tombol retry
    if (_errorMessage != null) {
      return Card(
        elevation: 4,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        clipBehavior: Clip.antiAlias,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF1a5276), Color(0xFF2e86c1)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            children: [
              const Icon(Icons.wifi_off_rounded,
                  color: Colors.white54, size: 36),
              const SizedBox(height: 8),
              Text(
                _errorMessage!,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    color: Colors.white70, fontSize: 13, height: 1.5),
              ),
              const SizedBox(height: 12),
              TextButton.icon(
                onPressed: _fetchJadwalSholat,
                icon: const Icon(Icons.refresh_rounded,
                    color: Color(0xFFD4AC0D), size: 18),
                label: const Text(
                  'Coba Lagi',
                  style:
                      TextStyle(color: Color(0xFFD4AC0D), fontSize: 13),
                ),
              ),
            ],
          ),
        ),
      );
    }

    // Data tersedia — tampilkan banner normal
    return _WaktuSholatBanner(jadwal: _jadwalSholat);
  }
}

// ─────────────────────────────────────────
// WIDGET: Banner Waktu Sholat
// ─────────────────────────────────────────
class _WaktuSholatBanner extends StatelessWidget {
  final List<_JadwalSholat> jadwal;

  const _WaktuSholatBanner({required this.jadwal});

  /// Dapatkan sholat berikutnya berdasarkan waktu sekarang
  _JadwalSholat _getSholatBerikutnya() {
    final now = TimeOfDay.now();
    final nowMinutes = now.hour * 60 + now.minute;

    for (final s in jadwal) {
      final parts = s.waktu.split(':');
      final m = int.parse(parts[0]) * 60 + int.parse(parts[1]);
      if (m > nowMinutes) return s;
    }
    return jadwal.first; // lewat Isya → wrap ke Subuh besok
  }

  @override
  Widget build(BuildContext context) {
    final berikutnya = _getSholatBerikutnya();

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1a5276), Color(0xFF2e86c1)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Label
            const Text(
              'Waktu Sholat Hari Ini · Surakarta',
              style: TextStyle(color: Colors.white70, fontSize: 12),
            ),
            const SizedBox(height: 8),

            // Sholat berikutnya
            Text(
              berikutnya.nama,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              '${berikutnya.waktu} WIB',
              style: const TextStyle(
                color: Color(0xFFD4AC0D),
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),

            // Row 5 waktu sholat — sholat aktif ditandai warna emas + titik
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: jadwal.map((s) {
                final isActive = s.nama == berikutnya.nama;
                return Column(
                  children: [
                    Text(
                      s.nama,
                      style: TextStyle(
                        color: isActive
                            ? const Color(0xFFD4AC0D)
                            : Colors.white70,
                        fontSize: 11,
                        fontWeight: isActive
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      s.waktu,
                      style: TextStyle(
                        color: isActive
                            ? const Color(0xFFD4AC0D)
                            : Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    // Titik indikator sholat aktif
                    Container(
                      width: isActive ? 6 : 6,
                      height: isActive ? 6 : 6,
                      decoration: BoxDecoration(
                        color: isActive
                            ? const Color(0xFFD4AC0D)
                            : Colors.transparent,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────
// WIDGET: Quick Info Section
// ─────────────────────────────────────────
class _QuickInfoSection extends StatelessWidget {
  const _QuickInfoSection();

  static const List<Map<String, dynamic>> _items = [
    {'icon': Icons.calendar_month_rounded, 'label': 'Agenda'},
    {'icon': Icons.campaign_rounded, 'label': 'Pengumuman'},
    {'icon': Icons.menu_book_rounded, 'label': 'Kajian'},
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: _items
          .map(
            (item) => Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: InkWell(
                  onTap: () {},
                  borderRadius: BorderRadius.circular(12),
                  child: Card(
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: Column(
                        children: [
                          Icon(
                            item['icon'] as IconData,
                            color: const Color(0xFFD4AC0D),
                            size: 30,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            item['label'] as String,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}

// ─────────────────────────────────────────
// WIDGET: Section Header dengan Lihat Semua
// ─────────────────────────────────────────
class _SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback onTapLihatSemua;

  const _SectionHeader({
    required this.title,
    required this.onTapLihatSemua,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1a5276),
          ),
        ),
        TextButton(
          onPressed: onTapLihatSemua,
          child: const Text(
            'Lihat Semua',
            style: TextStyle(color: Color(0xFF2e86c1), fontSize: 13),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────
// WIDGET: Item Berita
// ─────────────────────────────────────────
class _BeritaItem extends StatelessWidget {
  final Map<String, String> data;

  const _BeritaItem({required this.data});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar placeholder
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: const Color(0xFFE0E0E0),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.mosque_rounded,
                color: Color(0xFFBDBDBD),
                size: 36,
              ),
            ),
            const SizedBox(width: 12),
            // Konten
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data['judul']!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    data['tanggal']!,
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 11,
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
}

// ─────────────────────────────────────────
// WIDGET: Item Kegiatan Mendatang (Timeline)
// ─────────────────────────────────────────
class _KegiatanItem extends StatelessWidget {
  final Map<String, String> data;

  const _KegiatanItem({required this.data});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Kotak tanggal (navy)
            Container(
              width: 52,
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFF1a5276),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  Text(
                    data['tanggal']!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                  Text(
                    data['bulan']!,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 14),
            // Detail kegiatan
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data['nama']!,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    data['keterangan']!,
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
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
}