import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Supabase PKCE callbacks often arrive with `code` in the URL [fragment] (hash),
/// but [GoTrueClient.getSessionFromUrl] only reads `code` from [Uri.queryParameters].
/// Merging fragment query pairs into the query fixes recovery / magic-link on web.
Uri mergeAuthParamsFromFragmentIntoQuery(Uri uri) {
  if (uri.fragment.isEmpty) {
    return uri;
  }
  final Map<String, String> fromFragment = Uri.splitQueryString(uri.fragment);
  if (fromFragment.isEmpty) {
    return uri;
  }
  final bool queryHasCode = uri.queryParameters.containsKey('code');
  final bool fragmentHasCode = fromFragment.containsKey('code');
  final bool queryHasToken = uri.queryParameters.containsKey('access_token');
  final bool fragmentHasToken = fromFragment.containsKey('access_token');
  if (!queryHasCode && fragmentHasCode) {
    return uri.replace(
      queryParameters: {...uri.queryParameters, ...fromFragment},
      fragment: '',
    );
  }
  if (!queryHasToken && fragmentHasToken) {
    return uri.replace(
      queryParameters: {...uri.queryParameters, ...fromFragment},
      fragment: '',
    );
  }
  if (fromFragment.containsKey('error') &&
      !uri.queryParameters.containsKey('error')) {
    return uri.replace(
      queryParameters: {...uri.queryParameters, ...fromFragment},
      fragment: '',
    );
  }
  return uri;
}

bool looksLikeSupabaseAuthCallback(Uri uri) {
  final Map<String, String> combined = Map<String, String>.from(
    uri.queryParameters,
  );
  if (uri.fragment.isNotEmpty) {
    combined.addAll(Uri.splitQueryString(uri.fragment));
  }
  return combined.containsKey('code') ||
      combined.containsKey('access_token') ||
      combined.containsKey('error');
}

/// Call after [onAuthStateChange] is subscribed so PASSWORD_RECOVERY is received.
Future<void> tryRecoverSupabaseSessionFromCurrentUrl() async {
  final Uri raw = Uri.base;
  if (!looksLikeSupabaseAuthCallback(raw)) {
    return;
  }
  final Uri resolved = mergeAuthParamsFromFragmentIntoQuery(raw);
  try {
    await Supabase.instance.client.auth.getSessionFromUrl(resolved);
  } on AuthException catch (e, st) {
    if (kDebugMode) {
      debugPrint(
        'supabase_auth_callback_uri: getSessionFromUrl skipped or failed: $e',
      );
      debugPrint('$st');
    }
  }
}
