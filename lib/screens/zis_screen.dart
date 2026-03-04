import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ─────────────────────────────────────────
// KONSTANTA WARNA
// ─────────────────────────────────────────
const Color _navy = Color(0xFF1a5276);
const Color _navyLight = Color(0xFF2e86c1);
const Color _gold = Color(0xFFD4AC0D);
const Color _grey = Color(0xFF9e9e9e);
const Color _greyLight = Color(0xFFF5F5F5);

// ─────────────────────────────────────────
// DATA MODEL
// ─────────────────────────────────────────
class _JenisZis {
  final IconData icon;
  final String nama;
  final String deskripsi;
  const _JenisZis({required this.icon, required this.nama, required this.deskripsi});
}

class _RiwayatDonasi {
  final String inisial;
  final String nama;
  final String jenis;
  final String tanggal;
  final int nominal;
  const _RiwayatDonasi({
    required this.inisial,
    required this.nama,
    required this.jenis,
    required this.tanggal,
    required this.nominal,
  });
}

// ─────────────────────────────────────────
// DATA HARDCODE
// ─────────────────────────────────────────
const List<_JenisZis> _jenisZisList = [
  _JenisZis(
    icon: Icons.star_rounded,
    nama: 'Zakat Fitrah',
    deskripsi: 'Wajib di bulan Ramadan',
  ),
  _JenisZis(
    icon: Icons.monetization_on_rounded,
    nama: 'Zakat Mal',
    deskripsi: 'Zakat atas harta kekayaan',
  ),
  _JenisZis(
    icon: Icons.favorite_rounded,
    nama: 'Infaq',
    deskripsi: 'Nafkah di jalan Allah',
  ),
  _JenisZis(
    icon: Icons.volunteer_activism_rounded,
    nama: 'Sedekah',
    deskripsi: 'Berbagi kebaikan ikhlas',
  ),
];

const List<_RiwayatDonasi> _riwayatList = [
  _RiwayatDonasi(
    inisial: 'A',
    nama: 'A***d',
    jenis: 'Zakat Fitrah',
    tanggal: '28 Feb 2026',
    nominal: 50000,
  ),
  _RiwayatDonasi(
    inisial: 'S',
    nama: 'S***i',
    jenis: 'Sedekah',
    tanggal: '27 Feb 2026',
    nominal: 100000,
  ),
  _RiwayatDonasi(
    inisial: 'M',
    nama: 'M***n',
    jenis: 'Infaq',
    tanggal: '26 Feb 2026',
    nominal: 25000,
  ),
];

const List<int> _nominalList = [10000, 25000, 50000, 100000];
const List<String> _metodePembayaran = ['Transfer Bank', 'QRIS', 'Tunai'];

// ─────────────────────────────────────────
// MAIN SCREEN
// ─────────────────────────────────────────
class ZisScreen extends StatefulWidget {
  const ZisScreen({super.key});

  @override
  State<ZisScreen> createState() => _ZisScreenState();
}

class _ZisScreenState extends State<ZisScreen> {
  // State form donasi
  int? _selectedNominal;
  String _selectedMetode = 'Transfer Bank';
  final TextEditingController _nominalLainCtrl = TextEditingController();
  final TextEditingController _namaCtrl = TextEditingController();

  // Format rupiah
  String _formatRupiah(int nominal) {
    if (nominal >= 1000000) {
      return 'Rp ${(nominal / 1000000).toStringAsFixed(nominal % 1000000 == 0 ? 0 : 1)}jt';
    }
    if (nominal >= 1000) {
      return 'Rp ${(nominal / 1000).toStringAsFixed(nominal % 1000 == 0 ? 0 : 1)}rb';
    }
    return 'Rp $nominal';
  }

  String _formatRupiahFull(int nominal) {
    final s = nominal.toString();
    final buf = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write('.');
      buf.write(s[i]);
    }
    return 'Rp ${buf.toString()}';
  }

  @override
  void dispose() {
    _nominalLainCtrl.dispose();
    _namaCtrl.dispose();
    super.dispose();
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
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'ZIS',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            Text(
              'Zakat, Infaq & Sedekah',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),

      backgroundColor: _greyLight,

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),

            // ─────────────────────────────────────────
            // 2. BANNER MOTIVASI
            // ─────────────────────────────────────────
            const _BannerMotivasiWidget(),

            const SizedBox(height: 24),

            // ─────────────────────────────────────────
            // 3. PILIHAN JENIS ZIS
            // ─────────────────────────────────────────
            const Text(
              'Pilih Jenis ZIS',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: _navy,
              ),
            ),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.4,
              children: _jenisZisList
                  .map((jenis) => _JenisZisCard(jenis: jenis))
                  .toList(),
            ),

            const SizedBox(height: 24),

            // ─────────────────────────────────────────
            // 4. FORM DONASI CEPAT
            // ─────────────────────────────────────────
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Judul form
                    const Text(
                      'Donasi Cepat',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: _navy,
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Row tombol nominal
                    Row(
                      children: _nominalList.map((nominal) {
                        final isActive = _selectedNominal == nominal;
                        return Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(right: 6),
                            child: GestureDetector(
                              onTap: () => setState(() {
                                _selectedNominal = nominal;
                                _nominalLainCtrl.clear();
                              }),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                padding: const EdgeInsets.symmetric(vertical: 8),
                                decoration: BoxDecoration(
                                  color: isActive ? _gold : Colors.white,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: isActive ? _gold : _navy,
                                    width: 1.2,
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    _formatRupiah(nominal),
                                    style: TextStyle(
                                      color: isActive ? _navy : _navy,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 11,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 14),

                    // TextField nominal lain
                    TextField(
                      controller: _nominalLainCtrl,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      onChanged: (_) => setState(() => _selectedNominal = null),
                      decoration: InputDecoration(
                        prefixText: 'Rp ',
                        prefixStyle: const TextStyle(
                          color: _navy,
                          fontWeight: FontWeight.w600,
                        ),
                        hintText: 'Nominal lainnya',
                        hintStyle: const TextStyle(color: _grey, fontSize: 13),
                        filled: true,
                        fillColor: _greyLight,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // TextField nama donatur
                    TextField(
                      controller: _namaCtrl,
                      textCapitalization: TextCapitalization.words,
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.person_rounded,
                            color: _grey, size: 20),
                        hintText: 'Nama donatur',
                        hintStyle: const TextStyle(color: _grey, fontSize: 13),
                        filled: true,
                        fillColor: _greyLight,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Dropdown metode pembayaran
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: _greyLight,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: _selectedMetode,
                          isExpanded: true,
                          icon: const Icon(Icons.keyboard_arrow_down_rounded,
                              color: _grey),
                          style: const TextStyle(
                            color: Color(0xFF1a1a1a),
                            fontSize: 13,
                          ),
                          items: _metodePembayaran
                              .map(
                                (m) => DropdownMenuItem(
                                  value: m,
                                  child: Row(
                                    children: [
                                      const Icon(Icons.payment_rounded,
                                          color: _grey, size: 18),
                                      const SizedBox(width: 8),
                                      Text(m),
                                    ],
                                  ),
                                ),
                              )
                              .toList(),
                          onChanged: (val) =>
                              setState(() => _selectedMetode = val!),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),

                    // Tombol Donasi Sekarang
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _gold,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          'Donasi Sekarang',
                          style: TextStyle(
                            color: _navy,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // ─────────────────────────────────────────
            // 5. RIWAYAT DONASI TERBARU
            // ─────────────────────────────────────────
            const Text(
              'Donasi Terbaru',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: _navy,
              ),
            ),
            const SizedBox(height: 12),
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              color: Colors.white,
              child: Column(
                children: List.generate(_riwayatList.length, (i) {
                  final item = _riwayatList[i];
                  return Column(
                    children: [
                      _RiwayatItem(item: item, formatFull: _formatRupiahFull),
                      if (i < _riwayatList.length - 1)
                        const Divider(
                          height: 1,
                          indent: 64,
                          endIndent: 16,
                          color: Color(0xFFEEEEEE),
                        ),
                    ],
                  );
                }),
              ),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────
// WIDGET: Banner Motivasi
// ─────────────────────────────────────────
class _BannerMotivasiWidget extends StatelessWidget {
  const _BannerMotivasiWidget();

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1a5276), Color(0xFF1a3a5c)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        padding: const EdgeInsets.all(20),
        child: Stack(
          children: [
            // Ikon bintang emas di pojok kanan atas
            const Positioned(
              right: 0,
              top: 0,
              child: Icon(Icons.star_rounded, color: _gold, size: 40),
            ),
            // Konten ayat
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '"Perumpamaan orang yang menginfakkan hartanya di jalan Allah\nseperti sebutir biji yang menumbuhkan tujuh tangkai."',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontStyle: FontStyle.italic,
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Container(
                      width: 3,
                      height: 16,
                      decoration: BoxDecoration(
                        color: _gold,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'QS. Al-Baqarah: 261',
                      style: TextStyle(
                        color: _gold,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────
// WIDGET: Card Jenis ZIS
// ─────────────────────────────────────────
class _JenisZisCard extends StatelessWidget {
  final _JenisZis jenis;
  const _JenisZisCard({required this.jenis});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      color: Colors.white,
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(14),
        splashColor: _gold.withOpacity(0.2),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(jenis.icon, color: _gold, size: 32),
              const SizedBox(height: 8),
              Text(
                jenis.nama,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                  color: Color(0xFF1a1a1a),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                jenis.deskripsi,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 11, color: _grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────
// WIDGET: Item Riwayat Donasi
// ─────────────────────────────────────────
class _RiwayatItem extends StatelessWidget {
  final _RiwayatDonasi item;
  final String Function(int) formatFull;

  const _RiwayatItem({required this.item, required this.formatFull});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          // Avatar inisial
          CircleAvatar(
            radius: 22,
            backgroundColor: const Color(0xFF2e86c1).withOpacity(0.15),
            child: Text(
              item.inisial,
              style: const TextStyle(
                color: _navy,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Info donatur
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.nama,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: Color(0xFF1a1a1a),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  '${item.jenis} · ${item.tanggal}',
                  style: const TextStyle(fontSize: 11, color: _grey),
                ),
              ],
            ),
          ),
          // Nominal
          Text(
            formatFull(item.nominal),
            style: const TextStyle(
              color: _gold,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}