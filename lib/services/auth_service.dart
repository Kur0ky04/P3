import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  // Kunin ang instance ng Supabase client
  static final SupabaseClient supabase = Supabase.instance.client;

  // --- LOGIN ---
  static Future<bool> login(String email, String password) async {
    try {
      final response = await supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );
      
      return response.session != null;
    } on AuthException catch (e) {
      print("Login Auth Error: ${e.message}");
      return false;
    } catch (e) {
      print("Unexpected Login Error: $e");
      return false;
    }
  }

  // --- REGISTER ---
  static Future<bool> register({
    required String email, 
    required String password, 
    required String firstName, 
    required String lastName,
    required String username,
  }) async {
    try {
      final response = await supabase.auth.signUp(
        email: email,
        password: password,
        data: {
          'first_name': firstName,
          'last_name': lastName,
          'username': username, // Ise-save ang username sa metadata
        },
      );
      
      return response.user != null;
    } on AuthException catch (e) {
      print("Register Auth Error: ${e.message}");
      // MAHALAGA: Kailangan nating i-rethrow ito para masalo ng register.dart
      // at maipakita ang tamang error message sa user.
      rethrow; 
    } catch (e) {
      print("Unexpected Register Error: $e");
      return false;
    }
  }

  // --- LOGOUT ---
  static Future<void> logout() async {
    await supabase.auth.signOut();
  }

  // --- CHECK LOGIN ---
  static Future<bool> isLoggedIn() async {
    final session = supabase.auth.currentSession;
    return session != null;
  }

  // KUNIN ANG USER METADATA
  // Dito mo kukunin ang 'username', 'first_name', at 'last_name' sa Dashboard
  static Map<String, dynamic>? getUserData() {
    final user = supabase.auth.currentUser;
    return user?.userMetadata;
  }
}