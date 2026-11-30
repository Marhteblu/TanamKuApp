import 'detail_screen.dart';
import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../models/plant.dart';
import '../widgets/plant_card.dart';
import '../data/cart.dart';
import '../widgets/cart_button.dart';


class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  final _categories = ['Semua', 'Indoor', 'Outdoor', 'Sukulen', 'Pot'];
  int _selected = 0;
  String _query = '';

  List<Plant> get _filtered {
    final cat = _categories[_selected];
    return dummyPlants.where((p) {
      final okCat = cat == 'Semua' || p.category == cat;
      final okQuery = p.name.toLowerCase().contains(_query.toLowerCase());
      return okCat && okQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final list = _filtered;
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: _header()),
        SliverToBoxAdapter(child: _searchBar()),
        SliverToBoxAdapter(child: _categoryChips()),
        SliverToBoxAdapter(child: _reminderBanner()),
        SliverToBoxAdapter(child: _sectionTitle(list.length)),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          sliver: SliverGrid(
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 220,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.66,
            ),
                       delegate: SliverChildBuilderDelegate(
              (context, i) => PlantCard(
                plant: list[i],
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailScreen(plant: list[i]),
                  ),
                ),
                onAdd: () {
                  Cart.add(list[i]);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                        content: Text('${list[i].name} masuk keranjang'),
                        duration: const Duration(seconds: 1)),
                  );
                },
              ),
              childCount: list.length,
            ),
          ),
        ),
      ],
    );
  }

  Widget _header() => Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
        child: Row(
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
            const Text('TanamKu',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
            const Spacer(),
            const Icon(Icons.notifications_none),
            const SizedBox(width: 16),
            const CartButton(),
            const SizedBox(width: 16),
            const CircleAvatar(
              radius: 14,
              backgroundColor: AppColors.primary,
              child: Icon(Icons.person, size: 16, color: Colors.white),
            ),
          ],
        ),
      );

  Widget _searchBar() => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                onChanged: (v) => setState(() => _query = v),
                decoration: InputDecoration(
                  hintText: 'Cari tanaman hias, pot, pupuk...',
                  hintStyle: const TextStyle(color: AppColors.grey, fontSize: 14),
                  prefixIcon: const Icon(Icons.search, color: AppColors.grey),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xFFEAEFEA),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(Icons.tune),
            ),
          ],
        ),
      );

  Widget _categoryChips() => SizedBox(
        height: 64,
        child: ListView.separated(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          scrollDirection: Axis.horizontal,
          itemCount: _categories.length,
          separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemBuilder: (_, i) {
            final active = i == _selected;
            return GestureDetector(
              onTap: () => setState(() => _selected = i),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: active ? AppColors.primary : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                      color: active ? AppColors.primary : const Color(0xFFE5E7EB)),
                ),
                child: Text(
                  _categories[i],
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: active ? Colors.white : AppColors.text,
                  ),
                ),
              ),
            );
          },
        ),
      );

  Widget _reminderBanner() => Container(
        margin: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.banner,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text('Fitur Pengingat Pintar',
                        style: TextStyle(fontSize: 11)),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Mulai rawat tanaman pertamamu dengan pengingat otomatis.',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 4),
                  const Text('Pantau jadwal siram & jemur tepat waktu tanpa cemas.',
                      style: TextStyle(fontSize: 11, color: Color(0xFF3D5A4A))),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Container(
              width: 56,
              height: 56,
              decoration: const BoxDecoration(
                  color: Colors.white, shape: BoxShape.circle),
              child: const Icon(Icons.edit_calendar_outlined,
                  color: AppColors.primary),
            ),
          ],
        ),
      );

  Widget _sectionTitle(int count) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Koleksi Terfavorit',
                      style:
                          TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                  SizedBox(height: 2),
                  Text('Dipilih khusus untuk hunian segar & teduh',
                      style: TextStyle(fontSize: 12, color: AppColors.grey)),
                ],
              ),
            ),
            Text('$count Tanaman',
                style: const TextStyle(fontSize: 12, color: AppColors.grey)),
          ],
        ),
      );
}