import 'package:bcrypt/bcrypt.dart';

import '../models/user_model.dart';
import 'database_service.dart';

class AuthService {
  final DatabaseService _database = DatabaseService.instance;

  // REGISTER USER

  Future<int> registerUser({
    required String name,
    required String email,
    required String password,
  }) async {
    final existingUser = await _database.getUserByEmail(email);

    if (existingUser != null) {
      throw Exception('Email already registered');
    }

    final passwordHash = BCrypt.hashpw(password, BCrypt.gensalt());

    final user = UserModel(
      name: name.trim(),
      email: email.trim().toLowerCase(),
      passwordHash: passwordHash,
    );

    return await _database.insertUser(user.toMap());
  }

  // LOGIN USER

  Future<Map<String, dynamic>?> loginUser({
    required String email,
    required String password,
  }) async {
    final user = await _database.getUserByEmail(email);

    if (user == null) {
      return null;
    }

    final isPasswordCorrect = BCrypt.checkpw(password, user['password_hash']);

    if (isPasswordCorrect) {
      return user;
    }

    return null;
  }

  // CHECK EXISTING SESSION USER

  Future<Map<String, dynamic>?> getUserById(int id) async {
    return await _database.getUserById(id);
  }
}
