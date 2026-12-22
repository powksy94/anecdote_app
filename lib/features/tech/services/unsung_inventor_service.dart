import '../data/unsung_inventor_data.dart';
import '../../../core/models/content_data.dart';
import '../../../core/utils/flag_emoji.dart';

class UnsungInventorService {
  static List<UnsungInventorData>? _cache;

  Future<ContentData> getDailyContent() async {
    _cache ??= await loadUnsungInventors();
    final i = dailyUnsungInventor(_cache!);

    final buf = StringBuffer();
    buf.writeln('🛠️ Invention: ${i.invention}');
    buf.writeln('${flagEmoji(i.countryCode)} ${i.years ?? ''}'.trim());
    buf.writeln('💡 ${i.fact}');

    return ContentData(
      preview: i.name,
      details: buf.toString().trim(),
      hasDetails: true,
      imageUrl: i.imageUrl,
      noImageMessage: i.imageUrl == null ? '👤 No portrait available for this inventor' : null,
      lifeDatesUndocumented: i.years == null,
    );
  }
}
