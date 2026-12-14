import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/favorites_provider.dart';
import '../theme/app_theme.dart';
import 'admin_screen.dart';
import 'login_screen.dart';
import 'register_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: auth.isLoggedIn ? _loggedIn(context, auth) : _guest(context),
    );
  }

  Widget _guest(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.account_circle_outlined,
                size: 96, color: AppColors.accent),
            const SizedBox(height: 16),
            const Text(
              'Dobrodošao u Preprodaju',
              style: TextStyle(
                color: AppColors.text,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Prijavi se da postavljaš oglase i pratiš omiljene',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
              ),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
              ),
              child: const Text('Prijavi se'),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const RegisterScreen()),
              ),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
                foregroundColor: AppColors.accent,
                side: const BorderSide(color: AppColors.accent),
              ),
              child: const Text('Registruj se'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _loggedIn(BuildContext context, AuthProvider auth) {
    final user = auth.user!;
    final favoritesCount = context.watch<FavoritesProvider>().items.length;
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Center(
          child: CircleAvatar(
            radius: 44,
            backgroundColor: AppColors.accent,
            foregroundColor: Colors.black,
            child: Text(
              user.name[0].toUpperCase(),
              style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Center(
          child: Text(
            user.name,
            style: const TextStyle(
              color: AppColors.text,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Center(
          child: Text(user.email,
              style: const TextStyle(color: Colors.white70)),
        ),
        const SizedBox(height: 12),
        Center(
          child: Chip(
            label: Text(user.isAdmin ? 'Administrator' : 'Registrovani korisnik'),
            backgroundColor: AppColors.surface,
            side: BorderSide.none,
            labelStyle: const TextStyle(color: AppColors.accent),
          ),
        ),
        const Divider(height: 32, color: Colors.white24),
        ListTile(
          leading: const Icon(Icons.favorite, color: AppColors.accent),
          title: const Text('Praćeni oglasi'),
          trailing: Text(
            '$favoritesCount',
            style: const TextStyle(
              color: AppColors.accent,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        if (user.isAdmin)
          ListTile(
            leading: const Icon(Icons.admin_panel_settings,
                color: AppColors.accent),
            title: const Text('Admin panel'),
            trailing: const Icon(Icons.chevron_right, color: Colors.white70),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AdminScreen()),
            ),
          ),
        const SizedBox(height: 24),
        OutlinedButton.icon(
          onPressed: () => context.read<AuthProvider>().logout(),
          icon: const Icon(Icons.logout),
          label: const Text('Odjavi se'),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size.fromHeight(48),
            foregroundColor: AppColors.accent,
            side: const BorderSide(color: AppColors.accent),
          ),
        ),
      ],
    );
  }
}