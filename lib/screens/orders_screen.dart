import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../widgets/app_header.dart';
import '../widgets/plant_image.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        const AppHeader(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              _successBanner(),
              const SizedBox(height: 14),
              _trackingCard(),
              const SizedBox(height: 14),
              _orderCard(),
              const SizedBox(height: 14),
              _courierCard(),
              const SizedBox(height: 14),
              _doneCard(),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.calendar_today_outlined, size: 18),
                label: const Text('Lihat Jadwal Perawatan'),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  minimumSize: const Size.fromHeight(52),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
              ),
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.rate_review_outlined, size: 18),
                label: const Text('Beri Ulasan Penjual'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.text,
                  backgroundColor: const Color(0xFFEFF2EF),
                  minimumSize: const Size.fromHeight(52),
                  side: BorderSide.none,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _card({required Widget child, EdgeInsets? padding}) => Container(
        width: double.infinity,
        padding: padding ?? const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFFEDEFED)),
        ),
        child: child,
      );

  Widget _successBanner() => Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: const BoxDecoration(
                      color: Color(0xFF2D6A4F), shape: BoxShape.circle),
                  child: const Icon(Icons.check, color: Colors.white),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text('Paket Tiba dengan\nSelamat!',
                      style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          height: 1.25)),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.banner,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text('Selesai',
                      style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary)),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              'Pesanan telah diterima oleh penerima pada hari ini pukul 14:15 WIB.',
              style: TextStyle(fontSize: 12, color: Color(0xFFB7E4C7)),
            ),
          ],
        ),
      );

  Widget _trackingCard() {
    const steps = ['Dibuat', 'Diproses', 'Dikirim', 'Selesai'];
    return _card(
      child: Column(
        children: [
          const Row(
            children: [
              Expanded(
                child: Text('Lacak Perjalanan Paket',
                    style:
                        TextStyle(fontSize: 14, fontWeight: FontWeight.w800)),
              ),
              Text('Estimasi Tepat Waktu',
                  style: TextStyle(fontSize: 11, color: AppColors.grey)),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              for (var i = 0; i < steps.length; i++) ...[
                _stepDot(last: i == steps.length - 1),
                if (i < steps.length - 1)
                  Expanded(
                      child: Container(height: 2, color: AppColors.primary)),
              ],
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (final s in steps)
                Text(s,
                    style: const TextStyle(
                        fontSize: 11, fontWeight: FontWeight.w600)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _stepDot({required bool last}) => Container(
        width: 28,
        height: 28,
        decoration: const BoxDecoration(
            color: AppColors.primary, shape: BoxShape.circle),
        child: Icon(last ? Icons.eco : Icons.check,
            size: 15, color: Colors.white),
      );

  Widget _orderCard() => _card(
        child: Column(
          children: [
            const Row(
              children: [
                Icon(Icons.description_outlined,
                    size: 18, color: AppColors.primary),
                SizedBox(width: 8),
                Expanded(
                  child: Text('No. Pesanan',
                      style: TextStyle(
                          fontSize: 13, fontWeight: FontWeight.w700)),
                ),
                Text('#TNM-82910',
                    style:
                        TextStyle(fontSize: 13, fontWeight: FontWeight.w800)),
              ],
            ),
            const Divider(height: 24, color: Color(0xFFF0F0F0)),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const PlantImage(
                    path: 'assets/images/monstera.jpg', size: 64, radius: 10),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Flexible(
                            child: Text('Monstera Deliciosa',
                                style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w800)),
                          ),
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: const Color(0xFFEEEEEE),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Text('1x',
                                style: TextStyle(fontSize: 10)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      const Text('Tinggi 35-40cm • Pot Keramik Putih',
                          style:
                              TextStyle(fontSize: 11, color: AppColors.grey)),
                      const SizedBox(height: 8),
                      const Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('Rp  95.000',
                              style: TextStyle(
                                  fontSize: 14, fontWeight: FontWeight.w800)),
                          Spacer(),
                          Text('(termasuk kurir\ncepat)',
                              textAlign: TextAlign.right,
                              style: TextStyle(
                                  fontSize: 10, color: AppColors.grey)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      );

  Widget _courierCard() => _card(
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                      color: AppColors.mint, shape: BoxShape.circle),
                  child: const Icon(Icons.local_shipping_outlined,
                      size: 20, color: AppColors.primary),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('SiCepat Go-Green Tanaman',
                          style: TextStyle(
                              fontSize: 13, fontWeight: FontWeight.w800)),
                      Text('Pengemasan Khusus Hidup • Resi: SCG-992014',
                          style:
                              TextStyle(fontSize: 10, color: AppColors.grey)),
                    ],
                  ),
                ),
                const Icon(Icons.verified_user_outlined,
                    size: 18, color: AppColors.primary),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F7F5),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.location_on_outlined,
                      size: 18, color: AppColors.primary),
                  SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Alamat Pengantaran',
                            style: TextStyle(
                                fontSize: 12, fontWeight: FontWeight.w800)),
                        SizedBox(height: 4),
                        Text(
                          'Jl. Senopati Dalam No. 14, Kebayoran Baru, Jakarta Selatan, DKI Jakarta 12190',
                          style: TextStyle(
                              fontSize: 11,
                              height: 1.5,
                              color: AppColors.grey),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );

  Widget _doneCard() => Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFFD3EBDC),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                      color: Colors.white, shape: BoxShape.circle),
                  child: const Icon(Icons.local_florist,
                      size: 20, color: AppColors.primary),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Pesanan Selesai!',
                          style: TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w800)),
                      SizedBox(height: 4),
                      Text(
                        'Tanaman ini otomatis ditambahkan ke daftar "Tanaman Saya" beserta jadwal pengingat perawatannya (siram, cahaya, nutrisi).',
                        style: TextStyle(fontSize: 11, height: 1.5),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _chip(Icons.water_drop_outlined, 'Siram tiap 4 hari'),
                _chip(Icons.wb_sunny_outlined, 'Cahaya teduh'),
              ],
            ),
          ],
        ),
      );

  Widget _chip(IconData icon, String text) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: AppColors.primary),
            const SizedBox(width: 6),
            Text(text,
                style: const TextStyle(
                    fontSize: 11, fontWeight: FontWeight.w700)),
          ],
        ),
      );
}