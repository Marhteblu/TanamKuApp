import 'package:flutter/widgets.dart';


class Validators {
  static String? required(String? v, String label) {
    if (v == null || v.trim().isEmpty) return '$label wajib diisi';
    return null;
  }

  static String? email(String? v) {
    if (v == null || v.trim().isEmpty) return 'Email wajib diisi';
    final ok = RegExp(r'^[\w.+-]+@[\w-]+(\.[\w-]+)+$').hasMatch(v.trim());
    return ok ? null : 'Format email tidak valid';
  }

  static String? phone(String? v) {
    if (v == null || v.trim().isEmpty) return 'Nomor HP wajib diisi';
    final digits = normalizePhone(v);
    if (digits.length < 9 || digits.length > 13) {
      return 'Nomor HP harus 9-13 digit';
    }
    return null;
  }

  static String? password(String? v) {
    if (v == null || v.isEmpty) return 'Kata sandi wajib diisi';
    if (v.length < 8) return 'Minimal 8 karakter';
    final hasLetter = RegExp(r'[A-Za-z]').hasMatch(v);
    final hasDigit = RegExp(r'\d').hasMatch(v);
    if (!hasLetter || !hasDigit) return 'Harus mengandung huruf dan angka';
    return null;
  }

  static String? Function(String?) confirm(TextEditingController other) {
    return (v) {
      if (v == null || v.isEmpty) return 'Konfirmasi kata sandi wajib diisi';
      if (v != other.text) return 'Kata sandi tidak sama';
      return null;
    };
  }

  /// Ambil angka saja, buang awalan 0 atau 62 (agar 0812... dan 812... sama).
  static String normalizePhone(String v) {
    var d = v.replaceAll(RegExp(r'\D'), '');
    if (d.startsWith('62')) d = d.substring(2);
    if (d.startsWith('0')) d = d.substring(1);
    return d;
  }
}