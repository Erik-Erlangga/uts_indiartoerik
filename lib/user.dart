import 'package:flutter/foundation.dart';

class UserModel {
  final ValueNotifier<String> name;
  final ValueNotifier<String> email;

  UserModel({String? name, String? email})
      : name = ValueNotifier<String>(name ?? 'Pengguna'),
        email = ValueNotifier<String>(email ?? 'user@example.com');
}

// Shared current user instance
final currentUser = UserModel();
