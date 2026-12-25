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
  AppLanguage(locale: Locale('de'), nativeName: 'Deutsch',  cacheCode: 'de', translateCode: 'de'),
  AppLanguage(locale: Locale('it'), nativeName: 'Italiano', cacheCode: 'it', translateCode: 'it'),
  // Google Translate: "pt-PT" is European Portuguese, plain "pt" is Brazilian.
  AppLanguage(locale: Locale('pt'),       nativeName: 'Português (Portugal)', cacheCode: 'pt_PT', translateCode: 'pt-PT'),
  AppLanguage(locale: Locale('pt', 'BR'), nativeName: 'Português (Brasil)',   cacheCode: 'pt_BR', translateCode: 'pt'),
];
