import 'package:flutter/widgets.dart';
import 'app_languages.dart';
import 'match_app_language.dart';

/// MaterialApp.localeListResolutionCallback: walks the user's preferred
/// languages in order (device settings, or the manual choice from settings)
/// and keeps the first one the app offers. Falls back to English, never to
/// the first entry of the alphabetical supportedLocales.
Locale resolveAppLocale(List<Locale>? preferred, Iterable<Locale> supported) {
  for (final locale in preferred ?? const <Locale>[]) {
    final match = matchAppLanguage(locale);
    if (match != null) return match.locale;
  }
  return kAppLanguages.first.locale;
}
