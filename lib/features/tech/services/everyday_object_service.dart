import '../data/everyday_object_data.dart';
import '../../../core/models/content_data.dart';
import '../../../core/utils/flag_emoji.dart';

class EverydayObjectService {
  static List<EverydayObjectData>? _cache;

  Future<ContentData> getDailyContent() async {
    _cache ??= await loadEverydayObjects();
    final o = dailyEverydayObject(_cache!);

    final buf = StringBuffer();
    if (o.inventor != null) {
      buf.writeln('${flagEmoji(o.countryCode)} ${o.inventor}');
    } else if (o.countryCode != null) {
      buf.writeln('${flagEmoji(o.countryCode)} Unknown inventor');
    }
    buf.writeln('🗓️ Year: ${o.year}');
    buf.writeln('💡 ${o.fact}');

    return ContentData(
      preview: o.name,
      details: buf.toString().trim(),
      hasDetails: true,
      imageUrl: o.imageUrl,
      noImageMessage: o.imageUrl == null ? '📷 No image available for this object' : null,
    );
  }
}
