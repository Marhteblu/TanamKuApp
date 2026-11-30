import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import 'catalog_screen.dart';
import 'my_plants_screen.dart';
import 'orders_screen.dart';
import 'profile_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  // Halaman lain masih placeholder, nanti diganti di step berikutnya
  final _pages = const [
    CatalogScreen(),
    MyPlantsScreen(),
    OrdersScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: IndexedStack(index: _index, children: _pages)),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Color(0x14000000), blurRadius: 12)],
        ),
        child: NavigationBar(
          backgroundColor: Colors.white,
          elevation: 0,
          indicatorColor: Colors.transparent,
          selectedIndex: _index,
          onDestinationSelected: (i) => setState(() => _index = i),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.storefront_outlined, color: AppColors.grey),
              selectedIcon: Icon(Icons.storefront, color: AppColors.primary),
              label: 'Katalog',
            ),
            NavigationDestination(
              icon: Icon(Icons.local_florist_outlined, color: AppColors.grey),
              selectedIcon: Icon(Icons.local_florist, color: AppColors.primary),
              label: 'Tanaman Saya',
            ),
            NavigationDestination(
              icon: Icon(Icons.receipt_long_outlined, color: AppColors.grey),
              selectedIcon: Icon(Icons.receipt_long, color: AppColors.primary),
              label: 'Pesanan',
            ),
            NavigationDestination(
              icon: Icon(Icons.account_circle_outlined, color: AppColors.grey),
              selectedIcon: Icon(Icons.account_circle, color: AppColors.primary),
              label: 'Profil',
            ),
          ],
        ),
      ),
    );
  }
}