import 'package:flutter/material.dart';
import '../models/plant.dart';

class Cart {
  static final items = ValueNotifier<List<Plant>>([]);

  static void add(Plant p) => items.value = [...items.value, p];

  static void removeAt(int i) {
    final list = [...items.value];
    list.removeAt(i);
    items.value = list;
  }

  static void clear() => items.value = [];

  static int get total => items.value.fold(0, (sum, p) => sum + p.price);
}