import 'package:mhwilds_app/models/item.dart';

/// Tipo de misión (`kind`, discriminante de la unión en la API).
enum MissionKind {
  main,
  side,
  extra,
  optional,
  assignment;

  static MissionKind? tryParse(Object? v) {
    for (final k in values) {
      if (k.name == v) return k;
    }
    return null;
  }
}

/// Tipo de objetivo de una misión de caza (`objective.kind`).
enum ObjectiveKind {
  hunt,
  kill,
  capture,
  collect,
  transport,
  arena,
  bossRush,
  repel,
  unknown;

  static ObjectiveKind parse(Object? v) => switch (v) {
        'hunt' => hunt,
        'kill' => kill,
        'capture' => capture,
        'collect' => collect,
        'transport' => transport,
        'arena' => arena,
        'boss-rush' => bossRush,
        'repel' => repel,
        _ => unknown,
      };
}

/// Los textos del juego traen saltos de línea fijos: se cambian por espacios y
/// se unen las palabras partidas con guion («Auf-\r\ngabe» → «Aufgabe»).
String cleanGameText(Object? text) => text is String
    ? text
        .replaceAll(RegExp(r'(?<=\p{L})-\r?\n(?=\p{Ll})', unicode: true), '')
        .replaceAll(RegExp(r'\s*\r?\n\s*'), ' ')
        .trim()
    : '';

class MissionChapter {
  const MissionChapter(this.major, this.minor);
  final int major;
  final int? minor;

  static MissionChapter? fromJson(Object? json) {
    if (json is! Map || json['major'] is! int) return null;
    return MissionChapter(json['major'] as int, json['minor'] as int?);
  }

  @override
  String toString() => minor == null ? '$major' : '$major.$minor';
}

/// Monstruo objetivo, tal y como viene incrustado en la misión.
class MonsterTarget {
  const MonsterTarget(
      {required this.monsterId, required this.name, required this.count});
  final int monsterId;
  final String name;
  final int count;
}

class MissionObjective {
  const MissionObjective({
    required this.kind,
    required this.targets,
    this.locationId,
    this.locationName,
    this.maxPlayers,
    this.hunterRank,
  });

  final ObjectiveKind kind;
  final List<MonsterTarget> targets;
  final int? locationId;
  final String? locationName;
  final int? maxPlayers;
  final int? hunterRank;

  /// `target` es un objeto según la documentación; también se acepta una lista
  /// por si llegan varios. Los repetidos (dos Ajarakan) se suman en una entrada.
  factory MissionObjective.fromJson(Map<String, dynamic> json) {
    final raw = json['target'];
    final targets = <int, MonsterTarget>{};
    for (final Object? t in [if (raw is List) ...raw else raw]) {
      if (t is! Map) continue;
      final monster = t['monster'];
      if (monster is! Map || monster['id'] is! int) continue;
      final id = monster['id'] as int;
      targets[id] = MonsterTarget(
        monsterId: id,
        name: monster['name'] as String? ?? '',
        count: (targets[id]?.count ?? 0) + ((t['count'] as int?) ?? 1),
      );
    }
    final req = json['requirements'] as Map? ?? const {};
    final location = json['location'] as Map?;
    return MissionObjective(
      kind: ObjectiveKind.parse(json['kind']),
      targets: targets.values.toList(),
      locationId: location?['id'] as int?,
      locationName: location?['name'] as String?,
      maxPlayers: req['maxPlayers'] as int?,
      hunterRank: req['hunterRank'] as int?,
    );
  }
}

class MissionItemReward {
  const MissionItemReward(
      {required this.item, required this.amount, required this.chance});
  final Item item;
  final int amount;
  final int chance;
}

class MissionRewards {
  const MissionRewards({
    required this.zenny,
    required this.hunterRankPoints,
    required this.guildPoints,
    required this.items,
  });

  final int zenny;
  final int hunterRankPoints;
  final int guildPoints;
  final List<MissionItemReward> items;

  bool get isEmpty =>
      zenny == 0 && hunterRankPoints == 0 && guildPoints == 0 && items.isEmpty;

  factory MissionRewards.fromJson(Map<String, dynamic> json) => MissionRewards(
        zenny: (json['zenny'] as int?) ?? 0,
        hunterRankPoints: (json['hunterRankPoints'] as int?) ?? 0,
        guildPoints: (json['guildPoints'] as int?) ?? 0,
        items: [
          for (final i in (json['items'] as List? ?? const [])
              .cast<Map<String, dynamic>>())
            if (i['item'] is Map<String, dynamic>)
              MissionItemReward(
                item: Item.fromJson(i['item'] as Map<String, dynamic>),
                amount: (i['amount'] as int?) ?? 1,
                chance: (i['chance'] as int?) ?? 100,
              )
        ],
      );
}

class Mission {
  const Mission({
    required this.id,
    required this.kind,
    required this.title,
    required this.description,
    required this.sort,
    this.clientName,
    this.level,
    this.timeLimitMinutes,
    this.lives,
    this.chapter,
    this.tasks = const [],
    this.objective,
    this.rewards,
  });

  final int id;
  final MissionKind kind;
  final String title;
  final String description;

  /// Orden dentro de su [kind].
  final int sort;

  // Solo optional/assignment.
  final String? clientName;
  final int? level;
  final int? timeLimitMinutes;
  final int? lives;

  // Solo main/side/extra.
  final MissionChapter? chapter;
  final List<String> tasks;

  final MissionObjective? objective;
  final MissionRewards? rewards;

  bool get isQuest =>
      kind == MissionKind.optional || kind == MissionKind.assignment;

  /// Null si el tipo es desconocido (un tipo nuevo de la API no rompe la app).
  static Mission? tryFromJson(Map<String, dynamic> json) {
    final kind = MissionKind.tryParse(json['kind']);
    if (kind == null) return null;
    final obj = json['objective'];
    final rew = json['rewards'];
    final client = cleanGameText(json['clientName']);
    return Mission(
      id: json['id'] as int,
      kind: kind,
      title: cleanGameText(json['title']),
      description: cleanGameText(json['description']),
      sort: (json['sort'] as int?) ?? 0,
      clientName: client.isEmpty ? null : client,
      level: json['level'] as int?,
      timeLimitMinutes: json['timeLimitMinutes'] as int?,
      lives: json['lives'] as int?,
      chapter: MissionChapter.fromJson(json['chapter']),
      tasks: [
        for (final t in (json['tasks'] as List? ?? const [])
            .cast<Map<String, dynamic>>())
          cleanGameText(t['label'])
      ],
      objective:
          obj is Map<String, dynamic> ? MissionObjective.fromJson(obj) : null,
      rewards:
          rew is Map<String, dynamic> ? MissionRewards.fromJson(rew) : null,
    );
  }

  /// Descarta los tipos desconocidos.
  static List<Mission> listFromJson(List<dynamic> json) => [
        for (final e in json)
          if (tryFromJson(e as Map<String, dynamic>) case final m?) m
      ];
}
