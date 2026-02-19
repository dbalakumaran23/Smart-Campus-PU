import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/error/exceptions.dart';
import '../models/user_model.dart';
import 'auth_remote_data_source.dart';

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final SupabaseClient supabaseClient;

  AuthRemoteDataSourceImpl({required this.supabaseClient});

  @override
  Session? get currentSession => supabaseClient.auth.currentSession;

  @override
  Future<UserModel> login(String email, String password) async {
    try {
      final response = await supabaseClient.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (response.user == null) {
        throw AuthenticationException('Login failed: User is null');
      }

      // Fetch user profile to get role
      final profile = await supabaseClient
          .from('profiles')
          .select()
          .eq('id', response.user!.id)
          .single();

      return UserModel.fromJson({
        ...profile,
        'email': response.user!.email,
      });
    } on AuthException catch (e) {
      throw AuthenticationException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<UserModel> signUp(String email, String password, String role) async {
      try {
      final response = await supabaseClient.auth.signUp(
        email: email,
        password: password,
        data: {'role': role}, // metadata for triggers if needed
      );

      if (response.user == null) {
        throw AuthenticationException('Sign up failed: User is null');
      }
      
      // We assume a trigger creates the profile, or we create it here manually
      // For safety, let's create it manually if trigger isn't set up yet
      await supabaseClient.from('profiles').upsert({
        'id': response.user!.id,
        'role': role,
        'email': email,
      });

      return UserModel(
        id: response.user!.id,
        email: email,
        role: UserModel.parseRole(role),
      );
    } on AuthException catch (e) {
      throw AuthenticationException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> logout() async {
    try {
      await supabaseClient.auth.signOut();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    try {
      final user = supabaseClient.auth.currentUser;
      if (user == null) return null;

      final profile = await supabaseClient
          .from('profiles')
          .select()
          .eq('id', user.id)
          .single();

      return UserModel.fromJson({
        ...profile,
        'email': user.email,
      });
    } catch (e) {
      // If profile fetch fails, user might be logged out or deleted
      return null;
    }
  }
}
