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
  static const String storageBucket = 'extracts';
  static const int maxFreeUploadsPerMonth = 3;
  static const List<String> supportedFileExtensions = ['csv', 'pdf'];
  static const int maxFileSizeInMB = 10;
}
