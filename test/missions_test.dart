import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mhwilds_app/api/missions_api.dart';
import 'package:mhwilds_app/models/mission.dart';
import 'package:mhwilds_app/providers/filters/mission_filter.dart';
import 'package:mhwilds_app/providers/missions_provider.dart';
import 'package:mhwilds_app/screens/mission_details.dart';
import 'package:mhwilds_app/screens/missions_list.dart';
import 'package:mhwilds_app/utils/load_state.dart';

import 'overflow_helper.dart';

Map<String, dynamic> _quest(int id, String kind,
        {int sort = 0, List<Map<String, dynamic>>? values}) =>
    {
      'game_id': id,
      'kind': kind,
      'client_name': {'en': 'Alma'},
      'level': 3,
      'time_limit_minutes': 50,
      'lives': 3,
      'title': {'en': 'Title $id', 'es': 'Título $id'},
      'description': {'en': 'a\r\nb'},
      'chapter': null,
      'sort': sort,
      'objective': {
        'kind': 'hunt',
        'requirements': {'max_players': 4, 'hunter_rank': 9},
        'target': {'kind': 'monster', 'values': values ?? []},
        'location': 7,
      },
      'rewards': {
        'zenny': 100,
        'hunter_rank_points': 1,
        'guild_points': 2,
        'items': [
          {'item_id': 5, 'amount': 2, 'chance': 50}
        ],
      },
    };

void main() {
  group('localizedText', () {
    test('idioma pedido, si no inglés, si no cualquiera', () {
      expect(localizedText({'en': 'Hi', 'es': 'Hola'}, 'es'), 'Hola');
      expect(localizedText({'en': 'Hi'}, 'es'), 'Hi');
      expect(localizedText({'ja': 'こんにちは'}, 'es'), 'こんにちは');
      expect(localizedText(null, 'es'), '');
    });

    test('quita los saltos de línea del juego y une palabras partidas', () {
      expect(localizedText({'en': 'one\r\ntwo\r\n three'}, 'en'),
          'one two three');
      expect(localizedText({'de': 'die Auf-\r\ngabe'}, 'de'), 'die Aufgabe');
      // Un guion seguido de mayúscula no es una palabra partida.
      expect(localizedText({'en': 'Re-\r\nPlay'}, 'en'), 'Re- Play');
    });
  });

  group('Mission.listFromJson', () {
    test('elimina copias, tipos desconocidos y suma objetivos repetidos', () {
      final list = Mission.listFromJson([
        _quest(1, 'optional', sort: 10, values: [
          {'monster_id': 9, 'count': 1},
          {'monster_id': 9, 'count': 1},
        ]),
        _quest(1, 'optional', sort: 20), // copia
        _quest(1, 'assignment'), // mismo id, otro tipo: se conserva
        _quest(2, 'event'), // tipo nuevo del merger
      ], 'es');

      expect(list.map((m) => (m.gameId, m.kind)), [
        (1, MissionKind.optional),
        (1, MissionKind.assignment),
      ]);
      final first = list.first;
      expect(first.sort, 10);
      expect(first.title, 'Título 1');
      expect(first.description, 'a b');
      expect(first.objective!.targets.single.count, 2);
      expect(first.objective!.hunterRank, 9);
      expect(first.rewards!.items.single.amount, 2);
    });
  });

  group('datos reales (assets/data/missions.json)', () {
    final body = File('assets/data/missions.json').readAsStringSync();
    final missions = MissionsApi.parse(body, 'en');

    test('se leen todas, sin duplicados ni títulos vacíos', () {
      expect(missions, hasLength(greaterThan(200)));
      expect(
          missions.map((m) => (m.gameId, m.kind)).toSet(), hasLength(missions.length));
      expect(missions.where((m) => m.title.isEmpty), isEmpty);
      expect(missions.where((m) => m.description.contains('\n')), isEmpty);
    });

    test('quests con cliente y objetivo; las de historia con tareas', () {
      for (final m in missions.where((m) => m.isQuest)) {
        expect(m.clientName, isNotEmpty, reason: '${m.gameId}');
        expect(m.objective, isNotNull, reason: '${m.gameId}');
      }
      expect(missions.where((m) => m.kind == MissionKind.main && m.tasks.isNotEmpty),
          isNotEmpty);
    });

    test('todos los idiomas del archivo se resuelven', () {
      for (final lang in ['es', 'de', 'fr', 'it', 'pl', 'pt-BR', 'ja']) {
        final l = MissionsApi.parse(body, lang);
        expect(l.where((m) => m.title.isEmpty), isEmpty, reason: lang);
      }
    });
  });

  group('MissionsProvider', () {
    Future<MissionsProvider> loaded() async {
      final body = jsonEncode([
        _quest(3, 'assignment', sort: 1),
        _quest(2, 'optional', sort: 5),
        _quest(1, 'optional', sort: 2),
        {..._quest(0, 'main'), 'client_name': null, 'title': {'en': 'Story'}},
      ]);
      final p = MissionsProvider();
      // El provider real lee el asset; aquí se prueba solo la ordenación/filtro.
      p.onData(MissionsApi.parse(body, 'en'));
      return p;
    }

    test('ordena por tipo (historia primero) y por orden del juego', () async {
      final p = await loaded();
      expect(p.all.map((m) => m.gameId), [0, 1, 2, 3]);
    });

    test('filtra por tipo y por texto (título o cliente)', () async {
      final p = await loaded();
      expect(
          filterMissions(p.all, const MissionFilter(kind: MissionKind.optional))
              .map((m) => m.gameId),
          [1, 2]);
      expect(filterMissions(p.all, const MissionFilter(name: 'story')),
          hasLength(1));
      expect(filterMissions(p.all, const MissionFilter(name: 'ALMA')),
          hasLength(3));
      expect(
          filterMissions(p.all,
              const MissionFilter(kind: MissionKind.main, name: 'alma')),
          isEmpty);
    });

    test('setFilter conserva el filtro y clearFilters lo quita', () async {
      final p = await loaded();
      p.setFilter(const MissionFilter(kind: MissionKind.assignment));
      expect(p.missions, hasLength(1));
      expect(p.hasActiveFilter, isTrue);
      p.clearFilters();
      expect(p.missions, hasLength(4));
    });

    test('carga el asset real y emite Data', () async {
      TestWidgetsFlutterBinding.ensureInitialized();
      final p = MissionsProvider();
      await p.fetch();
      expect(p.state, isA<Data>());
      expect(p.all, isNotEmpty);
    });
  });

  group('pantallas', () {
    testWidgets('lista y detalle no desbordan (alemán, texto al 200 %)',
        (tester) async {
      final data = await FixtureProviders.load(tester);
      await pumpAtStress(tester, const MissionsList(), data: data);
      expect(data.missions.all, isNotEmpty);
      expect(find.text(data.missions.all.first.title), findsOneWidget);

      final mission = data.missions.all
          .firstWhere((m) => m.isQuest && m.rewards!.items.isNotEmpty);
      await pumpAtStress(tester, MissionDetails(mission: mission), data: data);
      expect(find.text(mission.title), findsWidgets);
    });
  });
}
