import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseClientProvider {
  static SupabaseClient get client => Supabase.instance.client;

  static Future<void> initialize({
    required String url,
    required String anonKey,
  }) async {
    _validateConfig(url: url, anonKey: anonKey);
    await Supabase.initialize(
      url: url,
      anonKey: anonKey,
      authOptions: FlutterAuthClientOptions(
        // PKCE stores a code_verifier when requesting reset; it must be read
        // back in the *same* browser storage. Email links are often opened in
        // another app/profile, so exchange fails. Implicit puts tokens in the
        // URL hash instead — works for password recovery on web.
        authFlowType: kIsWeb ? AuthFlowType.implicit : AuthFlowType.pkce,
      ),
    );
  }

  static void _validateConfig({
    required String url,
    required String anonKey,
  }) {
    if (url.isEmpty || anonKey.isEmpty) {
      throw StateError(
        'Supabase credentials not configured.\n'
        'Pass them via --dart-define-from-file=.env or '
        '--dart-define=SUPABASE_URL=... --dart-define=SUPABASE_ANON_KEY=...\n'
        'See .env.example for reference.',
      );
    }
    if (!url.startsWith('https://') && !url.startsWith('http://')) {
      throw StateError(
        'Invalid SUPABASE_URL: "$url". Must start with https:// or http://',
      );
    }
  }
}
