import 'dart:isolate';
import 'dart:convert';

import 'package:mhwilds_app/api/api_client.dart';
import 'package:mhwilds_app/api/cached_api.dart';
import 'package:mhwilds_app/models/monster.dart';
import 'package:mhwilds_app/utils/load_state.dart';

class MonstersApi {
  /// Incluye los monstruos pequeños. La API los pide con este parámetro hasta
  /// el 2027-01-23; después los devuelve siempre y lo ignora. La clave de caché
  /// propia evita servir la lista vieja (solo grandes) guardada con 'monsters'.
  static Stream<Data<List<Monster>>> watchMonsters(
          {bool force = false, String? lang, CachedApi? api}) =>
      (api ?? CachedApi.shared).watch('monsters', _parse,
          force: force,
          lang: lang,
          query: const {'includeSmallMonsters': 'true'},
          cacheKey: 'monsters_all');

  static Future<List<Monster>> _parse(String body) => Isolate.run(() {
        final List<dynamic> jsonData = json.decode(body);
        final monsters = jsonData.map((e) => Monster.fromJson(e)).toList();
        monsters.sort(
            (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
        return monsters;
      });

  static Future<Monster> fetchMonsterById(int monsterId, {String? lang}) async {
    final Map<String, dynamic> jsonData =
        await ApiClient.shared.getJson('monsters/$monsterId', lang: lang);
    return Monster.fromJson(jsonData);
  }
}
