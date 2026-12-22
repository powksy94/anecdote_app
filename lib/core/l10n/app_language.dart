import 'package:flutter/widgets.dart';

/// One language offered by the app: what the UI uses (ARB locale), what the
/// picker shows, and what the daily-content pipeline uses (cache + translation).
class AppLanguage {
  /// Locale of the matching ARB file (e.g. Locale('pt', 'BR') for app_pt_BR.arb).
  final Locale locale;

  /// Name shown in the language picker, written in the language itself.
  /// Never translated: a user must recognize their own language in any UI.
  final String nativeName;

  /// Suffix of the daily-content cache key (`daily_<type>_<cacheCode>`).
  final String cacheCode;

  /// Target code sent to Google Translate, or null for English (the source language).
  final String? translateCode;

  const AppLanguage({
    required this.locale,
    required this.nativeName,
    required this.cacheCode,
    required this.translateCode,
  });
}
