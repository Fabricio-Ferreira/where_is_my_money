import 'package:finance_ai/features/upload/presentation/pages/upload_page.dart';
import 'package:flutter/material.dart';
import 'package:finance_ai/core/constants/app_constants.dart';
import 'package:finance_ai/core/di/injection.dart';
import 'package:finance_ai/core/network/supabase_client_provider.dart';
import 'package:finance_ai/core/theme/app_theme.dart';
import 'package:finance_ai/core/widgets/supabase_password_recovery_listener.dart';

/// Used by [SupabasePasswordRecoveryListener] — it sits above [Navigator] in
/// [MaterialApp.builder], so dialogs must use this key's [BuildContext].
final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseClientProvider.initialize(
    url: AppConstants.supabaseUrl,
    anonKey: AppConstants.supabaseAnonKey,
  );
  await configureDependencies();
  runApp(const FinanceAiApp());
}

class FinanceAiApp extends StatelessWidget {
  const FinanceAiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: rootNavigatorKey,
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,
      builder: (BuildContext context, Widget? child) {
        return SupabasePasswordRecoveryListener(
          navigatorKey: rootNavigatorKey,
          child: child,
        );
      },
      home: const UploadPage(),
    );
  }
}
