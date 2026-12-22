import 'dart:convert';
import 'dart:math' as math;
import 'package:flutter/services.dart';

// n=name, inv=invention used every day, cc=ISO2 country code(s) ("/"-joined when several),
// yr=lifespan (null if undocumented), fa=fact, im=imageUrl

class UnsungInventorData {
  final String name, invention, countryCode, fact;
  final String? years;
  final String? imageUrl;

  const UnsungInventorData({
    required this.name, required this.invention, required this.countryCode, required this.fact,
    this.years, this.imageUrl,
  });

  factory UnsungInventorData.fromJson(Map<String, dynamic> j) => UnsungInventorData(
    name:        j['n']   as String,
    invention:   j['inv'] as String,
    countryCode: j['cc']  as String,
    fact:        j['fa']  as String,
    years:       j['yr']  as String?,
    imageUrl:    (j['im'] as String?)?.isEmpty == true ? null : j['im'] as String?,
  );
}

Future<List<UnsungInventorData>> loadUnsungInventors() async {
  final raw = await rootBundle.loadString('assets/tech/unsung_inventors.json');
  final list = jsonDecode(raw) as List;
  return list.map((e) => UnsungInventorData.fromJson(e as Map<String, dynamic>)).toList();
}

List<UnsungInventorData>? _shuffledCache;

UnsungInventorData dailyUnsungInventor(List<UnsungInventorData> items) {
  if (_shuffledCache == null) {
    final list = List<UnsungInventorData>.from(items);
    final rng = math.Random(20261223);
    for (int i = list.length - 1; i > 0; i--) {
      final j = rng.nextInt(i + 1);
      final tmp = list[i]; list[i] = list[j]; list[j] = tmp;
    }
    _shuffledCache = list;
  }
  final now = DateTime.now();
  final today = DateTime.utc(now.year, now.month, now.day);
  final origin = DateTime.utc(2026, 12, 23);
  final index = today.difference(origin).inDays.abs();
  return _shuffledCache![index % _shuffledCache!.length];
}
