import 'package:flutter/material.dart';

// ─────────────────────────────────────────
// KONSTANTA WARNA
// ─────────────────────────────────────────
const Color _navy = Color(0xFF1a5276);
const Color _gold = Color(0xFFD4AC0D);
const Color _grey = Color(0xFF9e9e9e);
const Color _greyLight = Color(0xFFF5F5F5);

// ─────────────────────────────────────────
// DATA MODEL
// ─────────────────────────────────────────
class _LayananItem {
  final IconData icon;
  final String label;
  const _LayananItem({required this.icon, required this.label});
}

class _AdminItem {
  final IconData icon;
  final String label;
  const _AdminItem({required this.icon, required this.label});
}

class _JamItem {
  final String hari;
  final String jam;
  final bool tutup;
  const _JamItem({required this.hari, required this.jam, this.tutup = false});
}

class _KontakItem {
  final IconData icon;
  final String label;
  const _KontakItem({required this.icon, required this.label});
}

// ─────────────────────────────────────────
// DATA HARDCODE
// ─────────────────────────────────────────
const List<_LayananItem> _layananUtama = [
  _LayananItem(icon: Icons.mosque_rounded, label: 'Jadwal Imam'),
  _LayananItem(icon: Icons.record_voice_over_rounded, label: 'Kajian Rutin'),
  _LayananItem(icon: Icons.church_rounded, label: 'Nikah'),
  _LayananItem(icon: Icons.child_care_rounded, label: 'TPQ'),
  _LayananItem(icon: Icons.library_books_rounded, label: 'Perpustakaan'),
  _LayananItem(icon: Icons.tour_rounded, label: 'Kunjungan'),
];

const List<_AdminItem> _adminList = [
  _AdminItem(
    icon: Icons.description_rounded,
    label: 'Surat Keterangan Aktif Sholat',
  ),
  _AdminItem(icon: Icons.how_to_reg_rounded, label: 'Pendaftaran Kajian'),
  _AdminItem(
    icon: Icons.volunteer_activism_rounded,
    label: 'Pendaftaran Relawan',
  ),
  _AdminItem(icon: Icons.contact_phone_rounded, label: 'Hubungi Admin'),
];

const List<_JamItem> _jamList = [
  _JamItem(hari: 'Senin - Jumat', jam: '08.00 - 16.00 WIB'),
  _JamItem(hari: 'Sabtu', jam: '08.00 - 12.00 WIB'),
  _JamItem(hari: 'Minggu & Libur', jam: 'Tutup', tutup: true),
];

const List<_KontakItem> _kontakList = [
  _KontakItem(icon: Icons.phone_rounded, label: 'Telepon'),
  _KontakItem(icon: Icons.chat_rounded, label: 'WhatsApp'),
  _KontakItem(icon: Icons.email_rounded, label: 'Email'),
];

// ─────────────────────────────────────────
// MAIN SCREEN
// ─────────────────────────────────────────
class LayananScreen extends StatelessWidget {
  const LayananScreen({super.key});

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
          'Layanan',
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
          children: const [
            SizedBox(height: 16),

            // ─────────────────────────────────────────
            // 2. BANNER SAMBUTAN LAYANAN
            // ─────────────────────────────────────────
            _BannerLayanan(),

            SizedBox(height: 24),

            // ─────────────────────────────────────────
            // 3. GRID LAYANAN UTAMA
            // ─────────────────────────────────────────
            Text(
              'Layanan Utama',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: _navy,
              ),
            ),
            SizedBox(height: 12),
            _GridLayanan(),

            SizedBox(height: 24),

            // ─────────────────────────────────────────
            // 4. LAYANAN ADMINISTRASI
            // ─────────────────────────────────────────
            Text(
              'Administrasi',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: _navy,
              ),
            ),
            SizedBox(height: 12),
            _AdminCard(),

            SizedBox(height: 24),

            // ─────────────────────────────────────────
            // 5. JAM OPERASIONAL
            // ─────────────────────────────────────────
            _JamLayananCard(),

            SizedBox(height: 24),

            // ─────────────────────────────────────────
            // 6. KONTAK DARURAT
            // ─────────────────────────────────────────
            Text(
              'Hubungi Kami',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: _navy,
              ),
            ),
            SizedBox(height: 12),
            _KontakRow(),

            SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────
// WIDGET: Banner Sambutan Layanan
// ─────────────────────────────────────────
class _BannerLayanan extends StatelessWidget {
  const _BannerLayanan();

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1a5276), Color(0xFF1c2833)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
        ),
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            // Teks kiri
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Apa yang bisa\nkami bantu?',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      height: 1.3,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Kami hadir untuk melayani jamaah',
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),
            // Ikon kanan
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.support_agent_rounded,
                color: _gold,
                size: 48,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────
// WIDGET: Grid Layanan Utama (3 kolom)
// ─────────────────────────────────────────
class _GridLayanan extends StatelessWidget {
  const _GridLayanan();

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 3,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      childAspectRatio: 1.0,
      children: _layananUtama
          .map((item) => _LayananCard(item: item))
          .toList(),
    );
  }
}

class _LayananCard extends StatelessWidget {
  final _LayananItem item;
  const _LayananCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: Colors.white,
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(12),
        splashColor: _gold.withOpacity(0.15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(item.icon, color: _gold, size: 30),
            const SizedBox(height: 8),
            Text(
              item.label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1a1a1a),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────
// WIDGET: Card Administrasi (ListTile)
// ─────────────────────────────────────────
class _AdminCard extends StatelessWidget {
  const _AdminCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: Colors.white,
      child: Column(
        children: List.generate(_adminList.length, (i) {
          final item = _adminList[i];
          return Column(
            children: [
              ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: _gold.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(item.icon, color: _gold, size: 22),
                ),
                title: Text(
                  item.label,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF1a1a1a),
                  ),
                ),
                trailing: const Icon(
                  Icons.chevron_right_rounded,
                  color: _grey,
                  size: 22,
                ),
                onTap: () {},
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
              ),
              if (i < _adminList.length - 1)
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
    );
  }
}

// ─────────────────────────────────────────
// WIDGET: Jam Layanan Card
// ─────────────────────────────────────────
class _JamLayananCard extends StatelessWidget {
  const _JamLayananCard();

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
                Icon(Icons.access_time_rounded, color: _gold, size: 22),
                SizedBox(width: 8),
                Text(
                  'Jam Layanan',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: _navy,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // Tabel jam operasional
            ..._jamList.map((jam) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 5,
                        child: Text(
                          jam.hari,
                          style: TextStyle(
                            fontSize: 13,
                            color: jam.tutup ? Colors.red : const Color(0xFF444444),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        width: 1,
                        height: 16,
                        color: const Color(0xFFDDDDDD),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        flex: 5,
                        child: Text(
                          jam.jam,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: jam.tutup ? Colors.red : _navy,
                          ),
                        ),
                      ),
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────
// WIDGET: Row Kontak
// ─────────────────────────────────────────
class _KontakRow extends StatelessWidget {
  const _KontakRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: _kontakList.map((item) {
        final isLast = item == _kontakList.last;
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(right: isLast ? 0 : 10),
            child: InkWell(
              onTap: () {},
              borderRadius: BorderRadius.circular(14),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: _gold,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: _gold.withOpacity(0.35),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(item.icon, color: Colors.white, size: 26),
                    const SizedBox(height: 6),
                    Text(
                      item.label,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}