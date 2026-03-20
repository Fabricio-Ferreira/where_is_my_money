import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:finance_ai/core/constants/app_constants.dart';

/// Resolves [redirectTo] for [SupabaseClient.auth.resetPasswordForEmail].
/// Returns null on non-web when no explicit URL is configured (Supabase uses
/// the project Site URL from the dashboard).
String? resolvePasswordResetRedirectUrl() {
  if (AppConstants.supabasePasswordResetRedirectUrl.isNotEmpty) {
    return AppConstants.supabasePasswordResetRedirectUrl;
  }
  if (kIsWeb) {
    return Uri.base.removeFragment().toString();
  }
  return null;
}
