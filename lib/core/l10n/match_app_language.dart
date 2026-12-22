import 'package:flutter/widgets.dart';
import 'app_language.dart';
import 'app_languages.dart';

/// The app language matching [locale], or null when the app doesn't offer it.
///
/// Order: exact language + country (pt_BR -> pt_BR), then the country-less
/// variant of the language (pt_PT, pt_AO -> pt ; de_AT -> de), then any
/// variant of the language.
AppLanguage? matchAppLanguage(Locale locale) {
  bool sameLang(AppLanguage l) => l.locale.languageCode == locale.languageCode;

  for (final l in kAppLanguages) {
    if (sameLang(l) && l.locale.countryCode == locale.countryCode) return l;
  }
  for (final l in kAppLanguages) {
    if (sameLang(l) && l.locale.countryCode == null) return l;
  }
  for (final l in kAppLanguages) {
    if (sameLang(l)) return l;
  }
  return null;
}
