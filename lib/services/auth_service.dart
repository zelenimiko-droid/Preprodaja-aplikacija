import '../models/app_user.dart';

class AuthService {
  Future<AppUser> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 600));
    if (password.length < 6) {
      throw Exception('Pogrešan email ili lozinka');
    }
    final isAdmin = email.toLowerCase() == 'admin@preprodaja.rs';
    return AppUser(
      id: isAdmin ? 0 : 1,
      name: isAdmin ? 'Admin' : _nameFromEmail(email),
      email: email,
      role: isAdmin ? UserRole.admin : UserRole.user,
    );
  }

  Future<AppUser> register(String name, String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 600));
    return AppUser(id: 1, name: name, email: email, role: UserRole.user);
  }

  String _nameFromEmail(String email) {
    final name = email.split('@').first;
    if (name.isEmpty) return 'Korisnik';
    return name[0].toUpperCase() + name.substring(1);
  }
}