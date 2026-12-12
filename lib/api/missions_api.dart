import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:mhwilds_app/models/mission.dart';
import 'package:mhwilds_app/utils/load_state.dart';

/// Las misiones aún no las sirve la API: salen de `assets/data/missions.json`
/// (la salida del merger de mhdb-wilds-data, con todos los idiomas).
/// shortcut: asset empaquetado; pasar a `CachedApi.watch('missions', …)` cuando
/// la API publique el endpoint (solo cambia esta clase).
class MissionsApi {
  static const asset = 'assets/data/missions.json';

  static Stream<Data<List<Mission>>> watchMissions(
      {required String lang, Future<String> Function()? load}) async* {
    final body = await (load ?? () => rootBundle.loadString(asset))();
    yield Data(parse(body, lang));
  }

  static List<Mission> parse(String body, String lang) =>
      Mission.listFromJson(json.decode(body) as List<dynamic>, lang);
}
