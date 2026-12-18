import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mhwilds_app/api/monsters_api.dart';
import 'package:mhwilds_app/screens/monster_details/monster_stats_section.dart';

import 'fake_cached_api.dart';

/// Monstruo pequeño tal y como lo devuelve la API: sin `size`, `resistances`,
/// `weaknesses`, `tips` ni `variants`.
const _blango = {
  'species': 'fanged-beast',
  'name': 'Blango',
  'description': 'Fanged beasts with snow-white pelts.',
  'ailments': [],
  'locations': [],
  'rewards': [],
  'elements': [],
  'features': '',
  'baseHealth': 300,
  'parts': [],
  'id': 46,
  'gameId': 123,
};

void main() {
  test('pide los monstruos pequeños y los cachea aparte de la lista vieja',
      () async {
    final requested = <Uri>[];
    final store = MemoryCacheStore();
    final api = fakeCachedApi((http.Request r) async {
      requested.add(r.url);
      if (r.url.path == '/version') {
        return http.Response('{"version":"v1"}', 200);
      }
      return http.Response(jsonEncode([_blango]), 200,
          headers: {'content-type': 'application/json; charset=utf-8'});
    }, store);

    final data = await MonstersApi.watchMonsters(api: api).last;

    final list = requested.firstWhere((u) => u.path.endsWith('/monsters'));
    expect(list.queryParameters['includeSmallMonsters'], 'true');
    expect(store.entries.keys.single, endsWith('/monsters_all'));
    final blango = data.value.single;
    expect(blango.name, 'Blango');
    expect(blango.size, isNull);
    expect(blango.weaknesses, isEmpty);
    // Sin tamaños no se inventa un rango a partir de la vida base.
    expect(MonsterStatsSection.formatSizeRange(blango), isNull);
  });
}
