import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../models/plant.dart';
import '../data/cart.dart';
import 'cart_screen.dart';

class DetailScreen extends StatelessWidget {
  final Plant plant;
  const DetailScreen({super.key, required this.plant});

  @override
  Widget build(BuildContext context) {
    final oldPrice = ((plant.price / 0.78) / 1000).round() * 1000;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: const Text('Detail Tanaman',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
        actions: const [
          Icon(Icons.share_outlined),
          SizedBox(width: 12),
          CircleAvatar(
            radius: 14,
            backgroundColor: AppColors.primary,
            child: Icon(Icons.person, size: 16, color: Colors.white),
          ),
          SizedBox(width: 16),
        ],
      ),
      body: ListView(
        children: [
          // Gambar
          Stack(
            children: [
              SizedBox(
                height: 300,
                width: double.infinity,
                child: Image.asset(
                  plant.image,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: AppColors.mint,
                    child: const Icon(Icons.local_florist,
                        size: 80, color: AppColors.primary),
                  ),
                ),
              ),
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                      color: Colors.white, shape: BoxShape.circle),
                  child: const Icon(Icons.favorite_border, size: 20),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Badge
                Row(
                  children: [
                    _pill('Pilihan Populer', AppColors.mint, AppColors.primary,
                        icon: Icons.check),
                    const SizedBox(width: 10),
                    const Icon(Icons.shield_outlined,
                        size: 16, color: AppColors.grey),
                    const SizedBox(width: 4),
                    const Text('Sehat & Berakar Kuat',
                        style: TextStyle(fontSize: 12, color: AppColors.grey)),
                  ],
                ),
                const SizedBox(height: 14),
                Text(plant.name,
                    style: const TextStyle(
                        fontSize: 22, fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                Text(plant.latin,
                    style: const TextStyle(
                        fontSize: 13,
                        fontStyle: FontStyle.italic,
                        color: AppColors.grey)),
                const SizedBox(height: 14),
                // Harga
                Row(
                  children: [
                    Text(formatRupiah(plant.price),
                        style: const TextStyle(
                            fontSize: 24, fontWeight: FontWeight.w800)),
                    const SizedBox(width: 8),
                    Text(formatRupiah(oldPrice),
                        style: const TextStyle(
                            fontSize: 13,
                            color: AppColors.grey,
                            decoration: TextDecoration.lineThrough)),
                    const SizedBox(width: 8),
                    _pill('Hemat 22%', const Color(0xFFEEEEEE),
                        const Color(0xFF444444)),
                  ],
                ),
                const SizedBox(height: 16),
                // Penjual
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 20,
                      backgroundColor: AppColors.primary,
                      child: Text('TH',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w700)),
                    ),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Toko Hijau Lestari',
                              style: TextStyle(
                                  fontSize: 14, fontWeight: FontWeight.w700)),
                          Row(
                            children: [
                              Icon(Icons.star, size: 13, color: AppColors.star),
                              SizedBox(width: 3),
                              Text('4.9  (1.2rb ulasan)',
                                  style: TextStyle(
                                      fontSize: 12, color: AppColors.grey)),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: const Color(0xFFE5E7EB)),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.circle, size: 8, color: Color(0xFF2D9D5C)),
                          SizedBox(width: 6),
                          Text('Tersedia', style: TextStyle(fontSize: 12)),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                _careCard(),
                const SizedBox(height: 24),
                const Text('Tentang Tanaman Ini',
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                const SizedBox(height: 8),
                const Text(
                  'Tanaman hias dengan ciri khas daun berlubang unik yang elegan. '
                  'Tahan di ruangan berpendingin udara dan efektif membantu '
                  'menyaring partikel udara dalam ruang tamu maupun ruang kerja Anda.',
                  style: TextStyle(
                      fontSize: 13, height: 1.6, color: AppColors.grey),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    _infoChip(Icons.local_shipping_outlined,
                        'Pengiriman Instan Aman'),
                    const SizedBox(width: 8),
                    _infoChip(Icons.shield_outlined, 'Garansi 7 Hari'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(top: BorderSide(color: Color(0xFFEEEEEE))),
          ),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                    onPressed: () {
                    Cart.add(plant);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Ditambahkan ke keranjang')),
                    );
                  },
                  icon: const Icon(Icons.shopping_bag_outlined, size: 18),
                  label: const Text('Keranjang'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.text,
                    minimumSize: const Size.fromHeight(48),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24)),
                    side: const BorderSide(color: Color(0xFFD1D5DB)),
                  ),
                ),
              ),
              const SizedBox(width: 12),
             Expanded(
                flex: 2,
                child: FilledButton.icon(
                  onPressed: () {
                    Cart.add(plant);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const CartScreen()),
                    );
                  },
                  icon: const Icon(Icons.arrow_forward, size: 18),
                  label: const Text('Beli Sekarang'),
                  iconAlignment: IconAlignment.end,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    minimumSize: const Size.fromHeight(48),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _pill(String text, Color bg, Color fg, {IconData? icon}) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration:
            BoxDecoration(color: bg, borderRadius: BorderRadius.circular(10)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 13, color: fg),
              const SizedBox(width: 4),
            ],
            Text(text,
                style: TextStyle(
                    fontSize: 12, fontWeight: FontWeight.w600, color: fg)),
          ],
        ),
      );

  Widget _infoChip(IconData icon, String text) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFFF3F4F6),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: AppColors.grey),
            const SizedBox(width: 6),
            Text(text, style: const TextStyle(fontSize: 11)),
          ],
        ),
      );

  Widget _careCard() => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.mint, width: 1.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                      color: AppColors.mint,
                      borderRadius: BorderRadius.circular(12)),
                  child: const Icon(Icons.calendar_month_outlined,
                      color: AppColors.primary),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Panduan & Jadwal Otomatis',
                          style: TextStyle(
                              fontSize: 15, fontWeight: FontWeight.w800)),
                      Text('Sinkron langsung ke modul Tanaman Saya',
                          style:
                              TextStyle(fontSize: 11, color: AppColors.grey)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                _careTile(Icons.water_drop, Colors.blue, 'Penyiraman',
                    '1x tiap 3 hari', 'Siram saat tanah kering'),
                const SizedBox(width: 10),
                _careTile(Icons.wb_sunny_outlined, Colors.orange,
                    'Sinar Matahari', 'Terang Sedang', 'Cahaya tak langsung'),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                _careTile(Icons.sentiment_satisfied_alt_outlined,
                    const Color(0xFF2D9D5C), 'Kesulitan', 'Sangat Ramah',
                    'Ideal untuk pemula'),
                const SizedBox(width: 10),
                _careTile(Icons.thermostat, const Color(0xFF2D9D5C),
                    'Suhu Optimal', '18°C – 28°C', 'Suhu ruangan tropis'),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFE3F5E8),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.auto_awesome, size: 18, color: AppColors.primary),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Tanaman ini cocok untuk dekorasi indoor. Aplikasi TanamKu '
                      'akan otomatis menambahkan jadwal siram ke Tanaman Saya '
                      'setelah pembelian.',
                      style: TextStyle(fontSize: 12, height: 1.5),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );

  Widget _careTile(
          IconData icon, Color color, String label, String value, String sub) =>
      Expanded(
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFF7F8F7),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, size: 14, color: color),
                  const SizedBox(width: 5),
                  Flexible(
                    child: Text(label,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            fontSize: 11, fontWeight: FontWeight.w600)),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(value,
                  style: const TextStyle(
                      fontSize: 13, fontWeight: FontWeight.w800)),
              Text(sub,
                  style: const TextStyle(fontSize: 10, color: AppColors.grey)),
            ],
          ),
        ),
      );
}