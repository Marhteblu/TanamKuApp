import 'package:flutter/material.dart';
import '../core/validators.dart';
import '../data/user_store.dart';
import '../core/app_colors.dart';
import '../widgets/auth_field.dart';
import 'main_shell.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _remember = true;
  static const _fieldBg = Color(0xFFF1F4F1);

   final _formKey = GlobalKey<FormState>();
  final _idCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  @override
  void dispose() {
    _idCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  void _login() {
    if (!_formKey.currentState!.validate()) return;

    final user = UserStore.login(_idCtrl.text, _passCtrl.text);
    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Email/No. HP atau kata sandi salah')),
      );
      return;
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const MainShell()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const SizedBox(height: 24),
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [
                    BoxShadow(color: Color(0x1A2D9D5C), blurRadius: 30),
                  ],
                ),
                child: const Icon(Icons.eco_outlined,
                    size: 36, color: AppColors.primary),
              ),
              const SizedBox(height: 16),
              const Text('Selamat Datang Kembali!',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
              const SizedBox(height: 6),
              const Text(
                'Masuk untuk memantau jadwal siram & koleksi\ntanaman kesayanganmu.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13, color: AppColors.grey),
              ),
              const SizedBox(height: 12),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                decoration: BoxDecoration(
                  color: AppColors.mint,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.eco, size: 13, color: AppColors.primary),
                    SizedBox(width: 6),
                    Text('1.420+ Tanaman disiram hari ini',
                        style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary)),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Nomor HP atau Email',
                            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
                        const SizedBox(height: 8),
                        AuthField(
                          hint: 'contoh@email.com atau 0812...',
                          icon: Icons.alternate_email,
                          fillColor: _fieldBg,
                          controller: _idCtrl,
                          validator: (v) => Validators.required(v, 'Email / No. HP'),
                        ),
                        const SizedBox(height: 16),
                        const Text('Kata Sandi',
                            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
                        const SizedBox(height: 8),
                        AuthField(
                          hint: 'Masukkan kata sandi akun',
                          icon: Icons.lock_outline,
                          isPassword: true,
                          fillColor: _fieldBg,
                          controller: _passCtrl,
                          validator: (v) => Validators.required(v, 'Kata sandi'),
                        ),
                      ],
                    ),
                  ),
                    
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        SizedBox(
                          width: 24,
                          height: 24,
                          child: Checkbox(
                            value: _remember,
                            activeColor: AppColors.primary,
                            onChanged: (v) =>
                                setState(() => _remember = v ?? false),
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text('Ingat Saya',
                            style: TextStyle(fontSize: 12)),
                        const Spacer(),
                        const Text('Lupa Kata Sandi?',
                            style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: AppColors.primary)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: _login,
                      icon: const Icon(Icons.arrow_forward, size: 18),
                      iconAlignment: IconAlignment.end,
                      label: const Text('Masuk Sekarang'),
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFF0F2E20),
                        minimumSize: const Size.fromHeight(52),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16)),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Center(
                      child: Text('atau masuk dengan',
                          style:
                              TextStyle(fontSize: 11, color: AppColors.grey)),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(child: _socialButton('Google', Icons.g_mobiledata, Colors.red)),
                        const SizedBox(width: 12),
                        Expanded(child: _socialButton('WhatsApp', Icons.chat, const Color(0xFF25D366))),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Belum punya akun? ',
                      style: TextStyle(fontSize: 13)),
                  GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const RegisterScreen()),
                    ),
                    child: const Text('Daftar Sekarang',
                        style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                            color: AppColors.primary,
                            decoration: TextDecoration.underline)),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFEAEFEA),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 18,
                      backgroundColor: AppColors.banner,
                      child: Icon(Icons.verified_user,
                          size: 18, color: AppColors.primary),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Keamanan Data & Garansi Tanaman',
                              style: TextStyle(
                                  fontSize: 13, fontWeight: FontWeight.w800)),
                          SizedBox(height: 2),
                          Text(
                            'Enkripsi SSL aman & garansi segar sampai di teras rumahmu.',
                            style:
                                TextStyle(fontSize: 11, color: AppColors.grey),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _socialButton(String text, IconData icon, Color color) => Container(
        height: 46,
        decoration: BoxDecoration(
          color: const Color(0xFFF1F4F1),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 22, color: color),
            const SizedBox(width: 6),
            Text(text,
                style:
                    const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
          ],
        ),
      );
}