import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AppSupabaseClient {
  const AppSupabaseClient(this.client);

  final SupabaseClient? client;

  bool get isConfigured => client != null;

  static Future<AppSupabaseClient> initialize() async {
    final url = dotenv.env['SUPABASE_URL']?.trim() ?? '';
    final publishableKey = dotenv.env['SUPABASE_PUBLISHABLE_KEY']?.trim() ?? '';
    final anonKey = dotenv.env['SUPABASE_ANON_KEY']?.trim() ?? '';
    final key = publishableKey.isNotEmpty ? publishableKey : anonKey;
    if (url.isEmpty || key.isEmpty) return const AppSupabaseClient(null);

    await Supabase.initialize(url: url, publishableKey: key);
    return AppSupabaseClient(Supabase.instance.client);
  }

  SupabaseClient get requiredClient {
    final value = client;
    if (value == null) {
      throw StateError('Supabase no está configurado.');
    }
    return value;
  }
}
