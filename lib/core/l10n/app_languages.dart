import 'package:flutter/widgets.dart';
import 'app_language.dart';

/// Single source of truth for the languages the app offers, in picker order.
///
/// English MUST stay first: it is the fallback when the device language is not
/// supported (see app_language_for.dart). Flutter's own fallback would pick the
/// first entry of the alphabetical AppLocalizations.supportedLocales instead,
/// which becomes Arabic once app_ar.arb exists.
const kAppLanguages = <AppLanguage>[
  AppLanguage(locale: Locale('en'), nativeName: 'English',  cacheCode: 'en', translateCode: null),
  AppLanguage(locale: Locale('fr'), nativeName: 'Français', cacheCode: 'fr', translateCode: 'fr'),
  AppLanguage(locale: Locale('es'), nativeName: 'Español',  cacheCode: 'es', translateCode: 'es'),
];
