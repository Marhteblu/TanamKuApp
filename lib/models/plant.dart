import 'package:flutter/material.dart';

class Plant {
  final String name;
  final String latin;
  final int price;
  final double rating;
  final String tag;
  final Color tagColor;
  final Color tagTextColor;
  final String image;
  final String category;

  const Plant({
    required this.name,
    required this.latin,
    required this.price,
    required this.rating,
    required this.tag,
    required this.tagColor,
    required this.tagTextColor,
    required this.image,
    required this.category,
  });
}

const _grey = Color(0xFFEEEEEE);
const _greyText = Color(0xFF555555);
const _mint = Color(0xFFD8F3DC);
const _mintText = Color(0xFF1B4332);
const _blue = Color(0xFFDCEBFA);
const _blueText = Color(0xFF2563A8);

const dummyPlants = [
  Plant(
    name: 'Monstera Deliciosa',
    latin: 'Tanaman Daun Belah',
    price: 85000,
    rating: 4.9,
    tag: 'Mudah Dirawat',
    tagColor: _grey,
    tagTextColor: _greyText,
    image: 'assets/images/monstera.jpg',
    category: 'Indoor',
  ),
  Plant(
    name: 'Lidah Mertua',
    latin: 'Sansevieria Trifasciata',
    price: 45000,
    rating: 4.8,
    tag: 'Tahan Banting',
    tagColor: _mint,
    tagTextColor: _mintText,
    image: 'assets/images/sansevieria.jpg',
    category: 'Indoor',
  ),
  Plant(
    name: 'Calathea Orbifolia',
    latin: 'Pola Daun Sutra',
    price: 95000,
    rating: 4.7,
    tag: 'Butuh Kelembapan',
    tagColor: _blue,
    tagTextColor: _blueText,
    image: 'assets/images/calathea.jpg',
    category: 'Indoor',
  ),
  Plant(
    name: 'Sirih Gading',
    latin: 'Golden Pothos',
    price: 35000,
    rating: 5.0,
    tag: 'Pemula Friendly',
    tagColor: _mint,
    tagTextColor: _mintText,
    image: 'assets/images/sirih_gading.jpg',
    category: 'Indoor',
  ),
  Plant(
    name: 'Kaktus Mini',
    latin: 'Echinopsis Calochlora',
    price: 25000,
    rating: 4.6,
    tag: 'Tahan Kering',
    tagColor: _mint,
    tagTextColor: _mintText,
    image: 'assets/images/kaktus.jpg',
    category: 'Sukulen',
  ),
  Plant(
    name: 'Bunga Kertas',
    latin: 'Bougainvillea',
    price: 55000,
    rating: 4.5,
    tag: 'Suka Matahari',
    tagColor: _blue,
    tagTextColor: _blueText,
    image: 'assets/images/bunga_kertas.jpg',
    category: 'Outdoor',
  ),
  Plant(
    name: 'Pot Terakota',
    latin: 'Pot Tanah Liat 20cm',
    price: 30000,
    rating: 4.8,
    tag: 'Aksesori',
    tagColor: _grey,
    tagTextColor: _greyText,
    image: 'assets/images/pot_terakota.jpg',
    category: 'Pot',
  ),
];

String formatRupiah(int v) {
  final s = v.toString();
  final buf = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) buf.write('.');
    buf.write(s[i]);
  }
  return 'Rp $buf';
}