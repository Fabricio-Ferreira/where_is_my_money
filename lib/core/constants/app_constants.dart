class AppConstants {
  static const String appName = 'Para Onde Foi Meu Dinheiro?';
  static const String supabaseUrl = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: '',
  );
  static const String supabaseAnonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
    defaultValue: '',
  );
  /// When non-empty, used as [redirectTo] for password reset emails. Must be
  /// listed under Authentication → URL Configuration → Redirect URLs in the
  /// Supabase dashboard. If empty, web builds use [Uri.base] at runtime.
  static const String supabasePasswordResetRedirectUrl = String.fromEnvironment(
    'SUPABASE_PASSWORD_RESET_REDIRECT_URL',
    defaultValue: '',
  );
  static const String storageBucket = 'extracts';
  static const int maxFreeUploadsPerMonth = 3;
  static const List<String> supportedFileExtensions = ['csv', 'pdf'];
  static const int maxFileSizeInMB = 10;
}
