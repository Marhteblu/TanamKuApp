import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      children: [
        _header(),
        const SizedBox(height: 16),
        _profileCard(),
        const SizedBox(height: 12),
        _statsRow(),
        const SizedBox(height: 12),
        _walletCard(),
        const SizedBox(height: 12),
        _orderStatusCard(),
        const SizedBox(height: 12),
        _menuCard('Preferensi & Layanan', const [
          _MenuItem(Icons.alarm, 'Jadwal & Pengingat Pintar',
              'Notifikasi siram, jemur, dan nutrisi'),
          _MenuItem(Icons.location_on_outlined, 'Alamat Pengiriman',
              'Rumah, Kebun Belakang, Kantor (3)'),
          _MenuItem(Icons.wb_sunny_outlined, 'Kondisi Ruangan & Cahaya',
              'Suhu ruangan 27°C • Cahaya tidak langsung'),
          _MenuItem(Icons.credit_card, 'Metode Pembayaran Tersimpan',
              'BCA Virtual Account, GoPay, QRIS'),
        ]),
        const SizedBox(height: 12),
        _menuCard('Bantuan & Keamanan', const [
          _MenuItem(Icons.support_agent, 'Dokter Tanaman 24/7',
              'Konsultasi daun kuning & hama gratis',
              live: true),
          _MenuItem(Icons.lock_outline, 'Keamanan Akun & Sandi',
              'PIN TanamPay aktif • Verifikasi 2 langkah'),
          _MenuItem(Icons.shield_outlined, 'Syarat & Garansi Tanaman Hidup',
              'Garansi 7 hari ganti baru jika layu'),
        ]),
        const SizedBox(height: 16),
        OutlinedButton.icon(
          onPressed: () => Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (_) => const LoginScreen()),
            (route) => false,
          ),
          icon: const Icon(Icons.logout, size: 18),
          label: const Text('Keluar dari Akun'),
          style: OutlinedButton.styleFrom(
            foregroundColor: const Color(0xFFD32F2F),
            backgroundColor: Colors.white,
            minimumSize: const Size.fromHeight(52),
            side: BorderSide.none,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18)),
          ),
        ),
        const SizedBox(height: 16),
        const Center(
          child: Text(
            'TanamKu v2.4.0 • Hijaukan Rumahmu\nTerdaftar di Kementerian Pertanian & PSE Kominfo',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 10, color: AppColors.grey, height: 1.5),
          ),
        ),
      ],
    );
  }

  Widget _header() => Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: const Icon(Icons.eco_outlined, color: AppColors.primary),
          ),
          const SizedBox(width: 12),
          const Text('Profil',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
          const Spacer(),
          const Icon(Icons.settings_outlined),
          const SizedBox(width: 16),
          const Icon(Icons.notifications_none),
          const SizedBox(width: 16),
          const CircleAvatar(
            radius: 14,
            backgroundColor: AppColors.primary,
            child: Icon(Icons.person, size: 16, color: Colors.white),
          ),
        ],
      );

  BoxDecoration get _cardDeco => BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      );

  Widget _profileCard() => Container(
        padding: const EdgeInsets.all(16),
        decoration: _cardDeco,
        child: Row(
          children: [
            const CircleAvatar(
              radius: 36,
              backgroundColor: AppColors.mint,
              child: Icon(Icons.person, size: 38, color: AppColors.primary),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Expanded(
                        child: Text('Budi Santoso',
                            style: TextStyle(
                                fontSize: 17, fontWeight: FontWeight.w800)),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF0F2F0),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.edit, size: 12),
                            SizedBox(width: 4),
                            Text('Ubah',
                                style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: const Color(0xFF3DAB75),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text('Urban Botanist • Lv. 3',
                        style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: Colors.white)),
                  ),
                  const SizedBox(height: 6),
                  const Row(
                    children: [
                      Icon(Icons.phone_android,
                          size: 13, color: AppColors.grey),
                      SizedBox(width: 4),
                      Text('+62 812-****-7890',
                          style: TextStyle(fontSize: 11)),
                    ],
                  ),
                  const SizedBox(height: 2),
                  const Row(
                    children: [
                      Icon(Icons.mail_outline,
                          size: 13, color: AppColors.grey),
                      SizedBox(width: 4),
                      Text('budi.santoso@email.com',
                          style: TextStyle(fontSize: 11)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      );

  Widget _statsRow() => Row(
        children: [
          _stat(Icons.inventory_2_outlined, '8 Pot', 'Koleksi Hidup', false),
          const SizedBox(width: 10),
          _stat(Icons.water_drop_outlined, '2 Selesai', 'Siram Hari Ini', true),
          const SizedBox(width: 10),
          _stat(Icons.auto_awesome, '98%', 'Skor Subur', false),
        ],
      );

  Widget _stat(IconData icon, String value, String label, bool green) =>
      Expanded(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: _cardDeco,
          child: Column(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: const BoxDecoration(
                    color: AppColors.mint, shape: BoxShape.circle),
                child: Icon(icon, size: 18, color: AppColors.primary),
              ),
              const SizedBox(height: 8),
              Text(value,
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: green ? AppColors.primary : AppColors.text)),
              const SizedBox(height: 2),
              Text(label,
                  style:
                      const TextStyle(fontSize: 10, color: AppColors.grey)),
            ],
          ),
        ),
      );

  Widget _walletCard() => Container(
        padding: const EdgeInsets.all(16),
        decoration: _cardDeco,
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: const BoxDecoration(
                      color: AppColors.primary, shape: BoxShape.circle),
                  child: const Icon(Icons.account_balance_wallet_outlined,
                      size: 20, color: Colors.white),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Saldo TanamPay',
                          style: TextStyle(
                              fontSize: 11, color: AppColors.grey)),
                      Text('Rp 145.000',
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.w800)),
                    ],
                  ),
                ),
                FilledButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.add, size: 16),
                  label: const Text('Isi Saldo'),
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF0F2E20),
                    textStyle: const TextStyle(
                        fontSize: 12, fontWeight: FontWeight.w700),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _miniBox(Icons.eco, '2.450', 'Poin Bibit'),
                const SizedBox(width: 10),
                _miniBox(Icons.confirmation_number_outlined, '2 Kupon',
                    'Voucher Hemat'),
              ],
            ),
          ],
        ),
      );

  Widget _miniBox(IconData icon, String title, String sub) => Expanded(
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFF1F4F1),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: const BoxDecoration(
                    color: AppColors.mint, shape: BoxShape.circle),
                child: Icon(icon, size: 16, color: AppColors.primary),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: const TextStyle(
                            fontSize: 13, fontWeight: FontWeight.w800)),
                    Text(sub,
                        style: const TextStyle(
                            fontSize: 10, color: AppColors.grey)),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, size: 18),
            ],
          ),
        ),
      );

  Widget _orderStatusCard() {
    Widget item(IconData icon, String label, int badge) => Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: const BoxDecoration(
                      color: Color(0xFFF0F2F0), shape: BoxShape.circle),
                  child: Icon(icon, size: 21),
                ),
                if (badge > 0)
                  Positioned(
                    top: -4,
                    right: -4,
                    child: Container(
                      width: 18,
                      height: 18,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                          color: Color(0xFF0F2E20), shape: BoxShape.circle),
                      child: Text('$badge',
                          style: const TextStyle(
                              fontSize: 10,
                              color: Colors.white,
                              fontWeight: FontWeight.w700)),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 6),
            Text(label, style: const TextStyle(fontSize: 11)),
          ],
        );

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDeco,
      child: Column(
        children: [
          const Row(
            children: [
              Expanded(
                child: Text('Status Pesanan',
                    style:
                        TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
              ),
              Text('Riwayat Transaksi >',
                  style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary)),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              item(Icons.receipt_long_outlined, 'Bayar', 0),
              item(Icons.inventory_2_outlined, 'Kemas', 1),
              item(Icons.local_shipping_outlined, 'Kirim', 1),
              item(Icons.check_circle_outline, 'Selesai', 0),
              item(Icons.rate_review_outlined, 'Ulas', 2),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F4F1),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    width: 48,
                    height: 40,
                    color: const Color(0xFFD9B98C),
                    child: const Icon(Icons.inventory_2,
                        size: 22, color: Colors.white),
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.circle,
                              size: 7, color: Color(0xFF2D9D5C)),
                          SizedBox(width: 6),
                          Text('Paket Sedang Dibawa Kurir',
                              style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primary)),
                        ],
                      ),
                      SizedBox(height: 2),
                      Text('Monstera Deliciosa (Pot Terakota)',
                          style: TextStyle(fontSize: 12)),
                    ],
                  ),
                ),
                const Icon(Icons.arrow_forward, size: 18),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _menuCard(String title, List<_MenuItem> items) => Container(
        padding: const EdgeInsets.all(16),
        decoration: _cardDeco,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style:
                    const TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
            const SizedBox(height: 10),
            for (final m in items)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: m.live
                            ? AppColors.mint
                            : const Color(0xFFF0F2F0),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(m.icon, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(m.title,
                                    style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w800)),
                              ),
                              if (m.live) ...[
                                const SizedBox(width: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: AppColors.mint,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: const Text('Live',
                                      style: TextStyle(
                                          fontSize: 9,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.primary)),
                                ),
                              ],
                            ],
                          ),
                          Text(m.sub,
                              style: const TextStyle(
                                  fontSize: 11, color: AppColors.grey)),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right, size: 20),
                  ],
                ),
              ),
          ],
        ),
      );
}

class _MenuItem {
  final IconData icon;
  final String title;
  final String sub;
  final bool live;
  const _MenuItem(this.icon, this.title, this.sub, {this.live = false});
}