import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../l10n/app_languages.dart';
import '../models/content_type.dart';
import '../models/content_data.dart';

class DailyCacheService {
  String _keyFor(ContentType type, {String locale = 'en'}) =>
      'daily_${type.name}_$locale';

  Future<ContentData?> getTodayContent(ContentType type,
      {String locale = 'en'}) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_keyFor(type, locale: locale));
    if (raw == null) return null;

    try {
      final data = jsonDecode(raw);
      final savedDate = DateTime.parse(data['date']);
      final today = DateTime.now();

      if (savedDate.year == today.year &&
          savedDate.month == today.month &&
          savedDate.day == today.day) {
        return ContentData(
          preview: data['preview'] ?? '',
          details: data['details'] ?? '',
          hasDetails: data['hasDetails'] ?? false,
          flagSvg: data['flagSvg'] as String?,
          quoteLang: data['quoteLang'] as String?,
          quoteEn: data['quoteEn'] as String?,
          quoteFr: data['quoteFr'] as String?,
          quoteEs: data['quoteEs'] as String?,
          filmTitleFr: data['filmTitleFr'] as String?,
          filmTitleEs: data['filmTitleEs'] as String?,
          filmTitleEn: data['filmTitleEn'] as String?,
          previewFr: data['previewFr'] as String?,
          previewEs: data['previewEs'] as String?,
          mandateNumber: data['mandateNumber'] as int?,
          imageUrl: data['imageUrl'] as String?,
          noImageMessage: data['noImageMessage'] as String?,
          warningText: data['warningText'] as String?,
          warningLevel: data['warningLevel'] as String?,
          imageNote: data['imageNote'] as String?,
          lifeDatesUndocumented: data['lifeDatesUndocumented'] as bool? ?? false,
          imageFitContain: data['imageFitContain'] as bool? ?? false,
        );
      }
      return null;
    } catch (e) {
      await clearCache(type);
      return null;
    }
  }

  Future<void> saveTodayContent(ContentType type, ContentData content,
      {String locale = 'en'}) async {
    final prefs = await SharedPreferences.getInstance();
    final data = {
      'date': DateTime.now().toIso8601String(),
      'preview': content.preview,
      'details': content.details,
      'hasDetails': content.hasDetails,
      if (content.flagSvg != null) 'flagSvg': content.flagSvg,
      if (content.quoteLang != null) 'quoteLang': content.quoteLang,
      if (content.quoteEn != null) 'quoteEn': content.quoteEn,
      if (content.quoteFr != null) 'quoteFr': content.quoteFr,
      if (content.quoteEs != null) 'quoteEs': content.quoteEs,
      if (content.filmTitleFr != null) 'filmTitleFr': content.filmTitleFr,
      if (content.filmTitleEs != null) 'filmTitleEs': content.filmTitleEs,
      if (content.filmTitleEn != null) 'filmTitleEn': content.filmTitleEn,
      if (content.previewFr != null) 'previewFr': content.previewFr,
      if (content.previewEs != null) 'previewEs': content.previewEs,
      if (content.mandateNumber != null) 'mandateNumber': content.mandateNumber,
      if (content.imageUrl != null) 'imageUrl': content.imageUrl,
      if (content.noImageMessage != null) 'noImageMessage': content.noImageMessage,
      if (content.warningText != null) 'warningText': content.warningText,
      if (content.warningLevel != null) 'warningLevel': content.warningLevel,
      if (content.imageNote != null) 'imageNote': content.imageNote,
      if (content.lifeDatesUndocumented) 'lifeDatesUndocumented': true,
      if (content.imageFitContain) 'imageFitContain': true,
    };
    await prefs.setString(_keyFor(type, locale: locale), jsonEncode(data));
  }

  Future<void> clearCache(ContentType type, {String? locale}) async {
    final prefs = await SharedPreferences.getInstance();
    if (locale != null) {
      await prefs.remove(_keyFor(type, locale: locale));
    } else {
      for (final language in kAppLanguages) {
        await prefs.remove(_keyFor(type, locale: language.cacheCode));
      }
    }
  }

  Future<void> clearAllCache() async {
    final prefs = await SharedPreferences.getInstance();
    for (final type in ContentType.values) {
      for (final language in kAppLanguages) {
        await prefs.remove(_keyFor(type, locale: language.cacheCode));
      }
    }
  }
}
