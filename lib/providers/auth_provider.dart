import 'package:material_ui/material_ui.dart';
import '../models/app_user.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _service;

  AuthProvider(this._service);

  AppUser? _user;
  bool _loading = false;
  String? _error;

  AppUser? get user => _user;
  bool get isLoggedIn => _user != null;
  bool get isAdmin => _user?.isAdmin ?? false;
  bool get loading => _loading;
  String? get error => _error;

  Future<bool> login(String email, String password) {
    return _run(
      () => _service.login(email, password),
      'Pogrešan email ili lozinka',
    );
  }

  Future<bool> register(String name, String email, String password) {
    return _run(
      () => _service.register(name, email, password),
      'Registracija nije uspela',
    );
  }

  void logout() {
    _user = null;
    notifyListeners();
  }

  Future<bool> _run(Future<AppUser> Function() action, String errorMessage) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _user = await action();
      _loading = false;
      notifyListeners();
      return true;
    } catch (_) {
      _error = errorMessage;
      _loading = false;
      notifyListeners();
      return false;
    }
  }
}