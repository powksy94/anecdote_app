import 'package:flutter/widgets.dart';
import 'app_language.dart';
import 'app_languages.dart';
import 'match_app_language.dart';

/// The app language for [locale], falling back to English (first of kAppLanguages).
AppLanguage appLanguageFor(Locale? locale) =>
    (locale == null ? null : matchAppLanguage(locale)) ?? kAppLanguages.first;
