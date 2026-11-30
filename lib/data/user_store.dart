import '../core/validators.dart';

class AppUser {
  final String name;
  final String phone;
  final String email;
  final String password;

  const AppUser({
    required this.name,
    required this.phone,
    required this.email,
    required this.password,
  });
}

class UserStore {
  // Akun contoh untuk demo: budi@email.com / tanamku123
  static final Map<String, AppUser> _users = {
    'budi@email.com': const AppUser(
      name: 'Budi Santoso',
      phone: '81234567890',
      email: 'budi@email.com',
      password: 'tanamku123',
    ),
  };

  static AppUser? current; // null = belum login (nullable)

  static bool exists(String email) =>
      _users.containsKey(email.trim().toLowerCase());

  static void register(AppUser user) {
    _users[user.email.trim().toLowerCase()] = user;
  }

  static AppUser? login(String id, String password) {
    final raw = id.trim();
    final key = raw.contains('@')
        ? raw.toLowerCase()
        : Validators.normalizePhone(raw);

    for (final u in _users.values) {
      final match = u.email.toLowerCase() == key || u.phone == key;
      if (match && u.password == password) {
        current = u;
        return u;
      }
    }
    return null;
  }
}