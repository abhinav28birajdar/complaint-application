import 'dart:typed_data';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../core/constants.dart';

class SupabaseService {
  static SupabaseService? _instance;
  static SupabaseService get instance => _instance ??= SupabaseService._();

  SupabaseService._();

  late final SupabaseClient _client;

  SupabaseClient get client => _client;

  Future<void> initialize() async {
    await Supabase.initialize(
      url: AppConstants.supabaseUrl,
      anonKey: AppConstants.supabaseAnonKey,
    );
    _client = Supabase.instance.client;
  }

  // Auth methods
  User? get currentUser => _client.auth.currentUser;

  Stream<AuthState> get authStateChanges => _client.auth.onAuthStateChange;

  Future<AuthResponse> signUp({
    required String email,
    required String password,
    required String fullName,
  }) async {
    return await _client.auth.signUp(
      email: email,
      password: password,
      data: {'full_name': fullName},
    );
  }

  Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) async {
    return await _client.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  Future<void> signOut() async {
    await _client.auth.signOut();
  }

  Future<void> resetPassword(String email) async {
    await _client.auth.resetPasswordForEmail(email);
  }

  // Database methods
  SupabaseQueryBuilder get profiles => _client.from('profiles');
  SupabaseQueryBuilder get complaints => _client.from('complaints');
  SupabaseQueryBuilder get departments => _client.from('departments');
  SupabaseQueryBuilder get categories => _client.from('categories');
  SupabaseQueryBuilder get complaintUpdates =>
      _client.from('complaint_updates');
  SupabaseQueryBuilder get citizenFeedback => _client.from('citizen_feedback');

  // Storage methods
  SupabaseStorageClient get storage => _client.storage;

  Future<String> uploadComplaintImage({
    required String fileName,
    required Uint8List fileBytes,
  }) async {
    await storage
        .from(AppConstants.complaintImagesBucket)
        .uploadBinary(fileName, fileBytes);

    return storage
        .from(AppConstants.complaintImagesBucket)
        .getPublicUrl(fileName);
  }

  // Edge Functions
  Future<FunctionResponse> invokeFunction(
    String functionName, {
    Map<String, dynamic>? body,
  }) async {
    return await _client.functions.invoke(functionName, body: body);
  }

  // Realtime subscriptions
  RealtimeChannel complaintUpdatesChannel() {
    return _client
        .channel('complaint-updates')
        .onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'public',
          table: 'complaints',
          callback: (payload) {
            // Handle real-time updates
          },
        );
  }
}
