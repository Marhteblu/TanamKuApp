import 'package:flutter/material.dart';
import '../core/validators.dart';
import '../data/user_store.dart';
import '../core/app_colors.dart';
import '../widgets/auth_field.dart';
import 'login_screen.dart';
import 'main_shell.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool _agree = false;

   final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  void _register() {
    if (!_formKey.currentState!.validate()) return;

    if (!_agree) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Setujui Syarat & Ketentuan terlebih dahulu')),
      );
      return;
    }

    final email = _emailCtrl.text.trim();
    if (UserStore.exists(email)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Email sudah terdaftar')),
      );
      return;
    }

    final user = AppUser(
      name: _nameCtrl.text.trim(),
      phone: Validators.normalizePhone(_phoneCtrl.text),
      email: email,
      password: _passCtrl.text,
    );
    UserStore.register(user);
    UserStore.current = user;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const MainShell()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: const Row(
          children: [
            Icon(Icons.eco_outlined, color: AppColors.primary),
            SizedBox(width: 8),
            Text('TanamKu',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: AppColors.mint,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text('SAHABAT BARU TANAMKU',
                  style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary)),
            ),
            const SizedBox(height: 12),
            const Text('Mulai Menanam Bersama\nTanamKu',
                style: TextStyle(
                    fontSize: 26, fontWeight: FontWeight.w800, height: 1.2)),
            const SizedBox(height: 8),
            const Text(
                'Daftar dalam 1 menit & dapatkan voucher belanja tanaman Rp25.000!',
                style: TextStyle(fontSize: 13, color: AppColors.grey)),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFD3F0DD),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: AppColors.banner,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.card_giftcard,
                        color: AppColors.primary),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Voucher Rp25.000 + E-Book',
                            style: TextStyle(
                                fontSize: 14, fontWeight: FontWeight.w800)),
                        Text(
                            'Bonus otomatis diaktifkan bersama panduan rawat tanaman gratis untuk pemula.',
                            style: TextStyle(fontSize: 11)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _label('Nama Lengkap'),
                  AuthField(
                    hint: 'Nama lengkap Anda',
                    icon: Icons.person_outline,
                    controller: _nameCtrl,
                    validator: (v) => Validators.required(v, 'Nama lengkap'),
                  ),
                  const SizedBox(height: 16),
                  _label('Nomor WhatsApp / Handphone'),
                  AuthField(
                    hint: '812-3456-7890',
                    icon: Icons.phone_outlined,
                    keyboardType: TextInputType.phone,
                    controller: _phoneCtrl,
                    validator: Validators.phone,
                  ),
                  const SizedBox(height: 16),
                  _label('Email Aktif'),
                  AuthField(
                    hint: 'emailanda@gmail.com',
                    icon: Icons.mail_outline,
                    keyboardType: TextInputType.emailAddress,
                    controller: _emailCtrl,
                    validator: Validators.email,
                  ),
                  const SizedBox(height: 16),
                  _label('Kata Sandi'),
                  AuthField(
                    hint: 'Buat kata sandi aman',
                    icon: Icons.lock_outline,
                    isPassword: true,
                    controller: _passCtrl,
                    validator: Validators.password,
                  ),
                  const SizedBox(height: 16),
                  _label('Konfirmasi Kata Sandi'),
                  AuthField(
                    hint: 'Ketik ulang kata sandi Anda',
                    icon: Icons.lock_reset,
                    isPassword: true,
                    controller: _confirmCtrl,
                    validator: Validators.confirm(_passCtrl),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 24,
                  height: 24,
                  child: Checkbox(
                    value: _agree,
                    activeColor: AppColors.primary,
                    onChanged: (v) => setState(() => _agree = v ?? false),
                  ),
                ),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text.rich(
                    TextSpan(
                      style: TextStyle(fontSize: 12),
                      children: [
                        TextSpan(text: 'Saya menyetujui '),
                        TextSpan(
                            text: 'Syarat & Ketentuan',
                            style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: AppColors.primary)),
                        TextSpan(text: ' serta '),
                        TextSpan(
                            text: 'Kebijakan Privasi',
                            style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: AppColors.primary)),
                        TextSpan(text: ' TanamKu.'),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: _register,
              icon: const Icon(Icons.arrow_forward, size: 18),
              iconAlignment: IconAlignment.end,
              label: const Text('Daftar Akun Baru'),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primary,
                minimumSize: const Size.fromHeight(52),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(26)),
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: GestureDetector(
                onTap: () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                ),
                child: const Text.rich(
                  TextSpan(
                    style: TextStyle(fontSize: 13),
                    children: [
                      TextSpan(text: 'Sudah punya akun? '),
                      TextSpan(
                          text: 'Masuk di sini',
                          style: TextStyle(
                              fontWeight: FontWeight.w800,
                              color: AppColors.primary)),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  Widget _label(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(text,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
      );
}