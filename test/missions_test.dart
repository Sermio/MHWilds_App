import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mhwilds_app/api/missions_api.dart';
import 'package:mhwilds_app/models/item.dart';
import 'package:mhwilds_app/models/mission.dart';
import 'package:mhwilds_app/providers/filters/mission_filter.dart';
import 'package:mhwilds_app/providers/missions_provider.dart';
import 'package:mhwilds_app/screens/item_details.dart';
import 'package:mhwilds_app/screens/mission_details.dart';
import 'package:mhwilds_app/screens/missions_list.dart';

import 'fixture_loader.dart';
import 'overflow_helper.dart';

Map<String, dynamic> _quest(int id, String kind,
        {int sort = 0, String? client = 'Alma', String? title}) =>
    {
      'id': id,
      'kind': kind,
      'clientName': client,
      'title': title ?? 'Title $id',
      'description': 'a\r\nb',
      'sort': sort,
      'objective': null,
      'rewards': null,
    };

/// Forma documentada de `objective`, con `requirements` (la API real aún no lo manda).
const _objective = {
  'kind': 'kill',
  'requirements': {'maxPlayers': 4, 'hunterRank': 9},
  'location': {'id': 2, 'name': 'Windward Plains'},
  'target': {
    'kind': 'monster',
    'monster': {'id': 24, 'gameId': 33, 'name': 'Chatacabra'},
    'count': 1,
  },
};

void main() {
  group('cleanGameText', () {
    test('quita los saltos de línea del juego y une palabras partidas', () {
      expect(cleanGameText('one\r\ntwo\r\n three'), 'one two three');
      expect(cleanGameText('die Auf-\r\ngabe'), 'die Aufgabe');
      // Un guion seguido de mayúscula no es una palabra partida.
      expect(cleanGameText('Re-\r\nPlay'), 'Re- Play');
      expect(cleanGameText(null), '');
    });
  });

  group('Mission.fromJson', () {
    test('fixture real de la API: tipos, textos, tareas y recompensas', () {
      final missions = Mission.listFromJson(loadFixture('missions'));
      expect(missions, hasLength(8));
      expect(missions.where((m) => m.title.isEmpty), isEmpty);
      expect(missions.where((m) => m.description.contains('\n')), isEmpty);

      final story = missions.firstWhere((m) => m.kind == MissionKind.main);
      expect(story.chapter, isNotNull);
      expect(story.tasks, isNotEmpty);
      expect(story.clientName, isNull);

      final quest = missions.firstWhere((m) => m.isQuest);
      expect(quest.clientName, isNotEmpty);
      expect(quest.level, isNotNull);
      final reward = quest.rewards!.items.first;
      expect(reward.item.name, isNotEmpty);
      expect(reward.chance, inInclusiveRange(1, 100));

      // Objetivo real: Arkveld en Windward Plains, sin `requirements`.
      final obj = quest.objective!;
      expect(obj.kind, ObjectiveKind.hunt);
      expect(obj.targets.single.name, 'Arkveld');
      expect(obj.targets.single.count, 1);
      expect((obj.locationId, obj.locationName), (2, 'Windward Plains'));
      expect(obj.hunterRank, isNull);
      expect(missions.where((m) => m.objective == null), hasLength(3));
    });

    test('objetivo con la forma documentada', () {
      final m =
          Mission.tryFromJson({..._quest(1, 'main'), 'objective': _objective})!;
      final obj = m.objective!;
      expect(obj.kind, ObjectiveKind.kill);
      expect(obj.hunterRank, 9);
      expect(obj.maxPlayers, 4);
      expect((obj.locationId, obj.locationName), (2, 'Windward Plains'));
      expect(obj.targets.single.monsterId, 24);
      expect(obj.targets.single.name, 'Chatacabra');
    });

    test('una lista de objetivos suma los repetidos', () {
      final target = _objective['target']!;
      final m = Mission.tryFromJson({
        ..._quest(1, 'optional'),
        'objective': {
          ..._objective,
          'target': [target, target],
        },
      })!;
      expect(m.objective!.targets.single.count, 2);
    });

    test('descarta tipos desconocidos', () {
      final list =
          Mission.listFromJson([_quest(1, 'optional'), _quest(2, 'event')]);
      expect(list.map((m) => m.id), [1]);
    });
  });

  group('MissionsProvider', () {
    Future<MissionsProvider> loaded() async {
      final body = jsonEncode([
        _quest(3, 'assignment', sort: 1),
        _quest(2, 'optional', sort: 5),
        _quest(1, 'optional', sort: 2),
        _quest(0, 'main', client: null, title: 'Story'),
      ]);
      final p = MissionsProvider();
      p.onData(await MissionsApi.parse(body));
      return p;
    }

    test('ordena por tipo (historia primero) y por orden del juego', () async {
      final p = await loaded();
      expect(p.all.map((m) => m.id), [0, 1, 2, 3]);
    });

    test('filtra por tipo y por texto (título o cliente)', () async {
      final p = await loaded();
      expect(
          filterMissions(p.all, const MissionFilter(kind: MissionKind.optional))
              .map((m) => m.id),
          [1, 2]);
      expect(filterMissions(p.all, const MissionFilter(name: 'story')),
          hasLength(1));
      expect(filterMissions(p.all, const MissionFilter(name: 'ALMA')),
          hasLength(3));
      expect(
          filterMissions(
              p.all, const MissionFilter(kind: MissionKind.main, name: 'alma')),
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
  });

  group('pantallas', () {
    testWidgets('lista y detalle no desbordan (alemán, texto al 200 %)',
        (tester) async {
      final data = await FixtureProviders.load(tester);
      await pumpAtStress(tester, const MissionsList(), data: data);
      expect(data.missions.all, isNotEmpty);
      expect(find.text(data.missions.all.first.title), findsOneWidget);

      final quest = data.missions.all
          .firstWhere((m) => m.isQuest && m.rewards!.items.isNotEmpty);
      await pumpAtStress(tester, MissionDetails(mission: quest), data: data);
      expect(find.text(quest.title), findsWidgets);
      // Objetivo real del fixture; a texto 200 % queda bajo el pliegue.
      final obj = quest.objective!;
      final target = obj.targets.single;
      for (final text in [
        obj.locationName!,
        '${target.name} × ${target.count}',
      ]) {
        await tester.scrollUntilVisible(find.text(text), 200,
            scrollable: find.byType(Scrollable).first);
        expect(find.text(text), findsOneWidget);
      }

      // El ítem incrustado en la recompensa no trae recetas: el detalle usa el
      // del catálogo (Potion tiene receta en el fixture).
      final potion =
          Item.fromJson({...loadFixture('items').first, 'recipes': []});
      expect(potion.recipes, isEmpty);
      await pumpAtStress(tester, ItemDetails(item: potion),
          data: data, locale: const Locale('en'));
      expect(find.text('Crafting Recipe:'), findsOneWidget);
    });

    testWidgets('la zona solo es pulsable si hay imágenes del mapa',
        (tester) async {
      final data = await FixtureProviders.load(tester);
      Future<void> pumpZone(int id, String name) async {
        final m = Mission.tryFromJson({
          ..._quest(1, 'main'),
          'objective': {
            ..._objective,
            'location': {'id': id, 'name': name},
          },
        });
        await pumpAtStress(tester, MissionDetails(mission: m!), data: data);
        await tester.scrollUntilVisible(find.text(name), 200,
            scrollable: find.byType(Scrollable).first);
      }

      await pumpZone(2, 'Windward Plains');
      expect(
          find.widgetWithText(TextButton, 'Windward Plains'), findsOneWidget);

      // Dragontorch Shrine no tiene assets en locationMapAssets.
      await pumpZone(9999, 'Dragontorch Shrine');
      expect(find.text('Dragontorch Shrine'), findsOneWidget);
      expect(
          find.widgetWithText(TextButton, 'Dragontorch Shrine'), findsNothing);
    });
  });
}
