import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../widgets/app_header.dart';
import '../widgets/plant_image.dart';

class MyPlantsScreen extends StatefulWidget {
  const MyPlantsScreen({super.key});

  @override
  State<MyPlantsScreen> createState() => _MyPlantsScreenState();
}

class _MyPlantsScreenState extends State<MyPlantsScreen> {
  bool _watered = false;
  bool _lightDone = false;

  int get _remaining => (_watered ? 0 : 1) + (_lightDone ? 0 : 1);

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        const AppHeader(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Expanded(
                    child: Text('Tanaman Saya',
                        style: TextStyle(
                            fontSize: 26, fontWeight: FontWeight.w800)),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.mint,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.eco, size: 14, color: AppColors.primary),
                        SizedBox(width: 6),
                        Text('Taman Sehat',
                            style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: AppColors.primary)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  const Icon(Icons.notifications_none,
                      size: 16, color: AppColors.grey),
                  const SizedBox(width: 6),
                  Text.rich(
                    TextSpan(
                      style: const TextStyle(
                          fontSize: 12, color: AppColors.grey),
                      children: [
                        TextSpan(
                            text: '$_remaining tanaman',
                            style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                color: AppColors.text)),
                        const TextSpan(text: ' butuh perhatian hari ini'),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _morningTip(),
              const SizedBox(height: 20),
              Row(
                children: [
                  const Icon(Icons.circle, size: 8),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text('Tugas Hari Ini',
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w800)),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8ECE8),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text('$_remaining Tersisa',
                        style: const TextStyle(
                            fontSize: 11, color: AppColors.grey)),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _taskCard(
                image: 'assets/images/monstera.jpg',
                name: 'Monstera Deliciosa',
                badge: _watered ? 'Sudah disiram' : 'Belum disiram',
                badgeBg: _watered
                    ? AppColors.mint
                    : const Color(0xFFFFE1E1),
                badgeFg: _watered
                    ? AppColors.primary
                    : const Color(0xFFD32F2F),
                infoIcon: Icons.water_drop_outlined,
                info: 'Jadwal Siram: Air 300ml pagi hari',
                time: 'Pukul 07.00 - 09.00 WIB',
                done: _watered,
                buttonText: 'Tandai Disiram',
                buttonIcon: Icons.water_drop_outlined,
                buttonLight: true,
                onPressed: () => setState(() => _watered = !_watered),
              ),
              const SizedBox(height: 12),
              _taskCard(
                image: 'assets/images/sansevieria.jpg',
                name: 'Sansevieria',
                badge: _lightDone ? 'Sudah dijemur' : 'Perlu Dijemur',
                badgeBg: _lightDone
                    ? AppColors.mint
                    : const Color(0xFFFFF0CC),
                badgeFg: _lightDone
                    ? AppColors.primary
                    : const Color(0xFFB7791F),
                infoIcon: Icons.wb_sunny_outlined,
                info: 'Jemur Cahaya Pagi: 15 menit',
                time: 'Cahaya tidak langsung',
                timeIcon: Icons.wb_twilight,
                done: _lightDone,
                buttonText: 'Selesai',
                buttonIcon: Icons.check,
                buttonLight: false,
                onPressed: () => setState(() => _lightDone = !_lightDone),
              ),
              const SizedBox(height: 16),
              _newPlantBanner(),
              const SizedBox(height: 20),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Koleksi Tanaman',
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w800)),
                        SizedBox(height: 2),
                        Text('Pantau kondisi dan riwayat pertumbuhan',
                            style: TextStyle(
                                fontSize: 12, color: AppColors.grey)),
                      ],
                    ),
                  ),
                  Text('Semua (6) >',
                      style: TextStyle(
                          fontSize: 12, fontWeight: FontWeight.w700)),
                ],
              ),
              const SizedBox(height: 12),
              _collectionCard(
                image: 'assets/images/monstera.jpg',
                location: 'Teras',
                name: 'Monstera Deliciosa',
                status: 'Subur & Sehat',
                info1: 'Hari ini',
                info2: 'Pupuk: 12 hari lagi',
                statLabel1: 'Kelembapan',
                statValue1: '78%',
                statSub1: 'Optimal',
                statLabel2: 'Suhu Udara',
                statValue2: '26°C',
              ),
              const SizedBox(height: 12),
              _collectionCard(
                image: 'assets/images/calathea.jpg',
                location: 'Kamar',
                name: 'Calathea Orbifolia',
                status: 'Butuh Semprot Embun',
                info1: 'Siram: Besok pagi',
                info2: 'Redup / Teduh',
                statLabel1: 'Kelembapan',
                statValue1: '55%',
                statSub1: '(Kering)',
                statLabel2: 'Kesehatan',
                statValue2: 'Baik',
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.add, size: 20),
                label: const Text('Tambah Tanaman Manual / Identifikasi Foto'),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  minimumSize: const Size.fromHeight(54),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18)),
                ),
              ),
              const SizedBox(height: 10),
              const Center(
                child: Text('Pernah beli di TanamKu? Tanaman akan otomatis masuk ke daftar ini.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 11, color: AppColors.grey)),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _morningTip() => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFFE3F1E7),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.wb_sunny_outlined,
                          size: 14, color: Color(0xFFB7791F)),
                      SizedBox(width: 6),
                      Text('TIPS PAGI',
                          style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: AppColors.grey)),
                    ],
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Sinar pagi ini optimal untuk fotosintesis. Waktu terbaik menyiram sebelum pukul 09:00.',
                    style: TextStyle(fontSize: 12, height: 1.4),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Container(
              width: 52,
              height: 52,
              decoration: const BoxDecoration(
                  color: Color(0xFFCDE8D5), shape: BoxShape.circle),
              child: const Icon(Icons.eco, color: AppColors.primary),
            ),
          ],
        ),
      );

  Widget _taskCard({
    required String image,
    required String name,
    required String badge,
    required Color badgeBg,
    required Color badgeFg,
    required IconData infoIcon,
    required String info,
    required String time,
    IconData timeIcon = Icons.access_time,
    required bool done,
    required String buttonText,
    required IconData buttonIcon,
    required bool buttonLight,
    required VoidCallback onPressed,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFEDEFED)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              PlantImage(path: image, size: 56),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(name,
                            style: const TextStyle(
                                fontSize: 14, fontWeight: FontWeight.w800)),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: badgeBg,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(badge,
                              style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: badgeFg)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(infoIcon, size: 13, color: AppColors.grey),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(info,
                              style: const TextStyle(
                                  fontSize: 11, color: AppColors.grey)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Divider(height: 24, color: Color(0xFFF0F0F0)),
          Row(
            children: [
              Icon(timeIcon, size: 15, color: AppColors.grey),
              const SizedBox(width: 6),
              Expanded(
                child: Text(time,
                    style: const TextStyle(
                        fontSize: 11, color: AppColors.grey)),
              ),
              FilledButton.icon(
                onPressed: onPressed,
                icon: Icon(done ? Icons.check_circle : buttonIcon, size: 16),
                label: Text(done ? 'Selesai ✓' : buttonText),
                style: FilledButton.styleFrom(
                  backgroundColor: done
                      ? const Color(0xFFE8ECE8)
                      : (buttonLight ? AppColors.banner : AppColors.primary),
                  foregroundColor: done
                      ? AppColors.grey
                      : (buttonLight ? AppColors.primary : Colors.white),
                  textStyle: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.w700),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 10),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _newPlantBanner() => Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Punya Tanaman Baru?',
                      style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: Colors.white)),
                  SizedBox(height: 4),
                  Text('Jadwalkan otomatis lewat identifikasi foto instan AI.',
                      style:
                          TextStyle(fontSize: 11, color: Color(0xFFB7E4C7))),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Container(
              width: 48,
              height: 48,
              decoration: const BoxDecoration(
                  color: Colors.white, shape: BoxShape.circle),
              child: const Icon(Icons.photo_camera_outlined,
                  color: AppColors.primary),
            ),
          ],
        ),
      );

  Widget _collectionCard({
    required String image,
    required String location,
    required String name,
    required String status,
    required String info1,
    required String info2,
    required String statLabel1,
    required String statValue1,
    required String statSub1,
    required String statLabel2,
    required String statValue2,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFEDEFED)),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  PlantImage(path: image, size: 64, radius: 14),
                  Positioned(
                    top: 0,
                    left: 0,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 2),
                      decoration: const BoxDecoration(
                        color: Color(0xCCFFFFFF),
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(14),
                            bottomRight: Radius.circular(8)),
                      ),
                      child: Text(location,
                          style: const TextStyle(
                              fontSize: 9, fontWeight: FontWeight.w700)),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name,
                        style: const TextStyle(
                            fontSize: 15, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.circle,
                            size: 8, color: Color(0xFF2D9D5C)),
                        const SizedBox(width: 6),
                        Text(status, style: const TextStyle(fontSize: 12)),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Flexible(
                          child: Text(info1,
                              style: const TextStyle(
                                  fontSize: 11, color: AppColors.grey)),
                        ),
                        const SizedBox(width: 10),
                        Flexible(
                          child: Text(info2,
                              style: const TextStyle(
                                  fontSize: 11, color: AppColors.grey)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Icon(Icons.more_vert, size: 18, color: AppColors.grey),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _stat(statLabel1, statValue1, statSub1),
              const SizedBox(width: 10),
              _stat(statLabel2, statValue2, ''),
            ],
          ),
        ],
      ),
    );
  }

  Widget _stat(String label, String value, String sub) => Expanded(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
            color: const Color(0xFFF5F7F5),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(label,
                    style: const TextStyle(
                        fontSize: 11, color: AppColors.grey)),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(value,
                      style: const TextStyle(
                          fontSize: 12, fontWeight: FontWeight.w800)),
                  if (sub.isNotEmpty)
                    Text(sub,
                        style: const TextStyle(
                            fontSize: 9, color: AppColors.grey)),
                ],
              ),
            ],
          ),
        ),
      );
}