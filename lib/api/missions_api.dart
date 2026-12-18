import 'dart:convert';

import 'package:mhwilds_app/api/cached_api.dart';
import 'package:mhwilds_app/models/mission.dart';
import 'package:mhwilds_app/utils/load_state.dart';

class MissionsApi {
  static Stream<Data<List<Mission>>> watchMissions(
          {bool force = false, String? lang, CachedApi? api}) =>
      (api ?? CachedApi.shared)
          .watch('missions', parse, force: force, lang: lang);

  static Future<List<Mission>> parse(String body) async =>
      Mission.listFromJson(json.decode(body) as List<dynamic>);
}
