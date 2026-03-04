import 'package:flutter/material.dart';

// ─────────────────────────────────────────
// KONSTANTA WARNA
// ─────────────────────────────────────────
const Color _navy = Color(0xFF1a5276);
const Color _gold = Color(0xFFD4AC0D);
const Color _grey = Color(0xFF9e9e9e);
const Color _greyLight = Color(0xFFF5F5F5);

// ─────────────────────────────────────────
// DATA STATISTIK MASJID
// ─────────────────────────────────────────
const List<Map<String, String>> _statistik = [
  {'angka': '500+', 'label': 'Kapasitas'},
  {'angka': '25+', 'label': 'Program'},
  {'angka': '10+', 'label': 'Tahun'},
];

// ─────────────────────────────────────────
// DATA MENU INFORMASI
// ─────────────────────────────────────────
class _InfoItem {
  final IconData icon;
  final String label;
  const _InfoItem({required this.icon, required this.label});
}

const List<_InfoItem> _infoList = [
  _InfoItem(icon: Icons.info_outline_rounded, label: 'Tentang Aplikasi'),
  _InfoItem(icon: Icons.privacy_tip_rounded, label: 'Kebijakan Privasi'),
  _InfoItem(icon: Icons.star_rate_rounded, label: 'Beri Nilai Aplikasi'),
  _InfoItem(icon: Icons.share_rounded, label: 'Bagikan Aplikasi'),
];

// ─────────────────────────────────────────
// MAIN SCREEN (StatefulWidget untuk Switch)
// ─────────────────────────────────────────
class ProfilScreen extends StatefulWidget {
  const ProfilScreen({super.key});

  @override
  State<ProfilScreen> createState() => _ProfilScreenState();
}

class _ProfilScreenState extends State<ProfilScreen> {
  // State switch pengaturan
  bool _notifAdzan = true;
  bool _modGelap = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ─────────────────────────────────────────
      // 1. APP BAR
      // ─────────────────────────────────────────
      appBar: AppBar(
        backgroundColor: _navy,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Text(
          'Profil',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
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
            // 2. HEADER PROFIL MASJID
            // ─────────────────────────────────────────
            const _HeaderProfilMasjid(),

            const SizedBox(height: 20),

            // ─────────────────────────────────────────
            // 3. TENTANG MASJID
            // ─────────────────────────────────────────
            const _TentangMasjidCard(),

            const SizedBox(height: 20),

            // ─────────────────────────────────────────
            // 4. MENU PENGATURAN APLIKASI
            // ─────────────────────────────────────────
            const Text(
              'Pengaturan',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: _navy,
              ),
            ),
            const SizedBox(height: 10),
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              color: Colors.white,
              child: Column(
                children: [
                  // Notifikasi Adzan (Switch)
                  _SwitchTile(
                    icon: Icons.notifications_rounded,
                    label: 'Notifikasi Adzan',
                    value: _notifAdzan,
                    onChanged: (v) => setState(() => _notifAdzan = v),
                  ),
                  const _Divider(),

                  // Mode Gelap (Switch)
                  _SwitchTile(
                    icon: Icons.dark_mode_rounded,
                    label: 'Mode Gelap',
                    value: _modGelap,
                    onChanged: (v) => setState(() => _modGelap = v),
                  ),
                  const _Divider(),

                  // Bahasa
                  const _InfoTile(
                    icon: Icons.language_rounded,
                    label: 'Bahasa',
                    trailing: 'Indonesia',
                  ),
                  const _Divider(),

                  // Ukuran Teks
                  const _InfoTile(
                    icon: Icons.text_fields_rounded,
                    label: 'Ukuran Teks',
                    trailing: 'Normal',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ─────────────────────────────────────────
            // 5. MENU INFORMASI APLIKASI
            // ─────────────────────────────────────────
            const Text(
              'Informasi',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: _navy,
              ),
            ),
            const SizedBox(height: 10),
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              color: Colors.white,
              child: Column(
                children: List.generate(_infoList.length, (i) {
                  final item = _infoList[i];
                  return Column(
                    children: [
                      ListTile(
                        leading: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: _gold.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(item.icon, color: _gold, size: 20),
                        ),
                        title: Text(
                          item.label,
                          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                        ),
                        trailing: const Icon(
                          Icons.chevron_right_rounded,
                          color: _grey,
                          size: 22,
                        ),
                        onTap: () {},
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 2),
                      ),
                      if (i < _infoList.length - 1)
                        const Divider(
                            height: 1,
                            indent: 64,
                            endIndent: 16,
                            color: Color(0xFFEEEEEE)),
                    ],
                  );
                }),
              ),
            ),

            const SizedBox(height: 32),

            // ─────────────────────────────────────────
            // 6. VERSI APLIKASI
            // ─────────────────────────────────────────
            const _VersiAplikasi(),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────
// WIDGET: Header Profil Masjid
// ─────────────────────────────────────────
class _HeaderProfilMasjid extends StatelessWidget {
  const _HeaderProfilMasjid();

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      clipBehavior: Clip.antiAlias,
      child: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1a5276), Color(0xFF1c2e40)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
        child: Column(
          children: [
            // Ikon masjid besar
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                shape: BoxShape.circle,
                border: Border.all(color: _gold.withOpacity(0.5), width: 2),
              ),
              child: const Icon(Icons.mosque_rounded, color: _gold, size: 72),
            ),
            const SizedBox(height: 14),

            // Nama masjid
            const Text(
              'Masjid Raya Sheikh Zayed Solo',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),

            // Alamat
            const Text(
              'Jl. Ahmad Yani, Gilingan, Banjarsari, Surakarta',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70, fontSize: 12),
            ),
            const SizedBox(height: 20),

            // Divider tipis
            Container(height: 1, color: Colors.white12),
            const SizedBox(height: 16),

            // Row statistik
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: _statistik.map((stat) {
                final isLast = stat == _statistik.last;
                return Expanded(
                  child: Column(
                    children: [
                      Text(
                        stat['angka']!,
                        style: const TextStyle(
                          color: _gold,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        stat['label']!,
                        style: const TextStyle(
                            color: Colors.white70, fontSize: 11),
                      ),
                    ],
                  ),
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
// WIDGET: Tentang Masjid Card
// ─────────────────────────────────────────
class _TentangMasjidCard extends StatelessWidget {
  const _TentangMasjidCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Judul
            const Row(
              children: [
                Icon(Icons.mosque_rounded, color: _gold, size: 20),
                SizedBox(width: 8),
                Text(
                  'Tentang Kami',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: _navy,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Deskripsi
            const Text(
              'Masjid Raya Sheikh Zayed Solo adalah masjid megah yang dibangun atas dasar persahabatan antara Indonesia dan Uni Emirat Arab, diresmikan pada tahun 2022 oleh Presiden Joko Widodo. '
              'Masjid ini mampu menampung hingga 10.000 jamaah dan menjadi pusat kegiatan keislaman, pendidikan, serta wisata religi di kota Solo. '
              'Dengan arsitektur khas Timur Tengah yang memukau, masjid ini hadir sebagai simbol toleransi dan kemajuan peradaban Islam di Indonesia.',
              style: TextStyle(
                fontSize: 13,
                color: Color(0xFF444444),
                height: 1.6,
              ),
            ),
            const SizedBox(height: 10),

            // Tombol selengkapnya
            GestureDetector(
              onTap: () {},
              child: const Text(
                'Selengkapnya',
                style: TextStyle(
                  color: _gold,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────
// WIDGET: Switch Tile (untuk Pengaturan)
// ─────────────────────────────────────────
class _SwitchTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _SwitchTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: _gold.withOpacity(0.12),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: _gold, size: 20),
      ),
      title: Text(
        label,
        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
      ),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeThumbColor: _gold,
        activeTrackColor: _gold.withOpacity(0.3),
        inactiveThumbColor: _grey,
        inactiveTrackColor: const Color(0xFFE0E0E0),
      ),
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
    );
  }
}

// ─────────────────────────────────────────
// WIDGET: Info Tile dengan Trailing Text
// ─────────────────────────────────────────
class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String trailing;

  const _InfoTile({
    required this.icon,
    required this.label,
    required this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: _gold.withOpacity(0.12),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: _gold, size: 20),
      ),
      title: Text(
        label,
        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            trailing,
            style: const TextStyle(color: _grey, fontSize: 12),
          ),
          const SizedBox(width: 4),
          const Icon(Icons.chevron_right_rounded, color: _grey, size: 20),
        ],
      ),
      onTap: () {},
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
    );
  }
}

// ─────────────────────────────────────────
// WIDGET: Divider helper
// ─────────────────────────────────────────
class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) {
    return const Divider(
        height: 1, indent: 64, endIndent: 16, color: Color(0xFFEEEEEE));
  }
}

// ─────────────────────────────────────────
// WIDGET: Versi Aplikasi Footer
// ─────────────────────────────────────────
class _VersiAplikasi extends StatelessWidget {
  const _VersiAplikasi();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        children: [
          Icon(Icons.mosque_rounded, color: _gold, size: 28),
          SizedBox(height: 6),
          Text(
            'Masjid Raya Sheikh Zayed Solo',
            style: TextStyle(
              color: _grey,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 4),
          Text(
            'Versi 1.0.0',
            style: TextStyle(color: Color(0xFFBDBDBD), fontSize: 11),
          ),
        ],
      ),
    );
  }
}