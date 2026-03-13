import 'package:flutter/foundation.dart';

/// خدمة تتبع نوع المستخدم (عميل / مؤسسة خدمات)
class UserRoleService extends ChangeNotifier {
  static final UserRoleService _instance = UserRoleService._internal();
  factory UserRoleService() => _instance;
  UserRoleService._internal();

  String _role = 'client'; // 'client' أو 'provider'

  String get role => _role;
  bool get isClient => _role == 'client';
  bool get isProvider => _role == 'provider';

  void setRole(String role) {
    _role = role;
    notifyListeners();
  }
}
