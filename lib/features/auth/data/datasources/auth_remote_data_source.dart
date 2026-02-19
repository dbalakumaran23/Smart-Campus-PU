import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login(String email, String password);
  Future<UserModel> signUp(String email, String password, String role);
  Future<void> logout();
  Future<UserModel?> getCurrentUser();
  Session? get currentSession;
}
