import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/content_data.dart';

class TranslationService {
  final String apiKey;

  TranslationService({required this.apiKey});

  static const String _endpoint =
      'https://translation.googleapis.com/language/translate/v2';

  // Correspond aux emojis des plages Unicode courantes
  static final _emojiRegex = RegExp(
    r'[\u{1F000}-\u{1FAFF}][\u{FE0F}\u{20E3}]?|'
    r'[\u{2000}-\u{2BFF}][\u{FE0F}]?',
    unicode: true,
  );

  /// Remplace chaque emoji par [E0], [E1]... et stocke les emojis dans [out].
  static String _maskEmojis(String text, List<String> out) {
    out.clear();
    return text.replaceAllMapped(_emojiRegex, (m) {
      out.add(m.group(0)!);
      return '[E${out.length - 1}]';
    });
  }

  /// Restaure les emojis depuis les placeholders [E0], [E1]...
  static String _restoreEmojis(String masked, List<String> emojis) {
    return masked.replaceAllMapped(
      RegExp(r'\[E(\d+)\]'),
      (m) {
        final idx = int.tryParse(m.group(1) ?? '') ?? -1;
        return (idx >= 0 && idx < emojis.length) ? emojis[idx] : m.group(0)!;
      },
    );
  }

  Future<String> translateText(String text, String targetLang) async {
    return _translateText(text, targetLang);
  }

  // Google Translate API v2 may return HTML entities and tags even with
  // format:'text'. Strip them so Flutter's Text widget doesn't show raw markup.
  static String _cleanTranslated(String text) {
    var result = text
        .replaceAll('&amp;', '&')
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>')
        .replaceAll('&quot;', '"')
        .replaceAll('&#39;', "'")
        .replaceAll('&nbsp;', ' ');
    result = result.replaceAll(RegExp(r'<[^>]+>'), '');
    return result;
  }

  Future<String> _translateText(String text, String targetLang) async {
    final emojis = <String>[];
    final masked = _maskEmojis(text, emojis);

    final response = await http.post(
      Uri.parse('$_endpoint?key=$apiKey'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'q': masked,
        'source': 'en',
        'target': targetLang,
        'format': 'text',
      }),
    ).timeout(const Duration(seconds: 10));

    if (response.statusCode != 200) {
      throw Exception('Translation error (${response.statusCode})');
    }

    final data = jsonDecode(response.body);
    final raw = data['data']['translations'][0]['translatedText'] as String;
    return _restoreEmojis(_cleanTranslated(raw), emojis);
  }

  static String _maskTerms(String text, List<String> terms) {
    var result = text;
    for (int i = 0; i < terms.length; i++) {
      if (terms[i].isNotEmpty) result = result.replaceAll(terms[i], '[N$i]');
    }
    return result;
  }

  static String _restoreTerms(String text, List<String> terms) {
    var result = text;
    for (int i = 0; i < terms.length; i++) {
      if (terms[i].isNotEmpty) result = result.replaceAll('[N$i]', terms[i]);
    }
    return result;
  }

  Future<ContentData> translateContent(
    ContentData content, {
    required String targetLang,
    bool skipPreview = false,
  }) async {
    if (targetLang == 'en') return content;

    final translatedPreview = skipPreview
        ? content.preview
        : await _translateText(content.preview, targetLang);

    String translatedDetails = content.details;
    if (content.hasDetails && content.details.isNotEmpty) {
      final terms = content.protectedTerms;
      // Translate line by line rather than the whole block at once: the
      // Translate API does not guarantee preserving the exact newline
      // structure of multi-line input, so a single call can unpredictably
      // merge or reflow lines that were meant to stay visually separated.
      final lines = content.details.split('\n');
      final translatedLines = await Future.wait(lines.map((line) async {
        if (line.trim().isEmpty) return line;
        final toTranslate = terms.isNotEmpty ? _maskTerms(line, terms) : line;
        final translatedLine = await _translateText(toTranslate, targetLang);
        return terms.isNotEmpty ? _restoreTerms(translatedLine, terms) : translatedLine;
      }));
      translatedDetails = translatedLines.join('\n');
    }

    String? translatedWarning = content.warningText;
    if (content.warningText != null && content.warningText!.isNotEmpty) {
      translatedWarning = await _translateText(content.warningText!, targetLang);
    }

    String? translatedImageNote = content.imageNote;
    if (content.imageNote != null && content.imageNote!.isNotEmpty) {
      translatedImageNote = await _translateText(content.imageNote!, targetLang);
    }

    return ContentData(
      preview: translatedPreview,
      details: translatedDetails,
      hasDetails: content.hasDetails,
      imageUrl: content.imageUrl,
      noImageMessage: content.noImageMessage,
      flagSvg: content.flagSvg,
      quoteLang: content.quoteLang,
      quoteEn: content.quoteEn,
      quoteFr: content.quoteFr,
      quoteEs: content.quoteEs,
      filmTitleFr: content.filmTitleFr,
      filmTitleEs: content.filmTitleEs,
      filmTitleEn: content.filmTitleEn,
      previewFr: content.previewFr,
      previewEs: content.previewEs,
      mandateNumber: content.mandateNumber,
      elementSymbol: content.elementSymbol,
      elementAtomicNumber: content.elementAtomicNumber,
      warningText: translatedWarning,
      warningLevel: content.warningLevel,
      imageNote: translatedImageNote,
      lifeDatesUndocumented: content.lifeDatesUndocumented,
      imageFitContain: content.imageFitContain,
      protectedTerms: content.protectedTerms,
    );
  }
}
