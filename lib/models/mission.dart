/// Tipo de misión tal y como lo escribe el merger (`kind`).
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

/// Elige [lang] de un mapa de traducciones; si falta, inglés y luego cualquiera.
/// Sustituye los saltos de línea del juego por espacios (unen una palabra
/// partida con guion: «Auf-\r\ngabe» → «Aufgabe»).
String localizedText(Object? map, String lang) {
  if (map is! Map) return '';
  String? pick(String k) {
    final v = map[k];
    return v is String && v.trim().isNotEmpty ? v : null;
  }

  final raw = pick(lang) ??
      pick('en') ??
      map.values
          .whereType<String>()
          .firstWhere((s) => s.trim().isNotEmpty, orElse: () => '');
  return raw
      .replaceAll(RegExp(r'(?<=\p{L})-\r?\n(?=\p{Ll})', unicode: true), '')
      .replaceAll(RegExp(r'\s*\r?\n\s*'), ' ')
      .trim();
}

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

class MonsterTarget {
  const MonsterTarget({required this.monsterGameId, required this.count});
  final int monsterGameId;
  final int count;
}

class MissionObjective {
  const MissionObjective({
    required this.kind,
    required this.targets,
    required this.stageGameId,
    required this.maxPlayers,
    this.hunterRank,
  });

  final ObjectiveKind kind;
  final List<MonsterTarget> targets;
  final int stageGameId;
  final int maxPlayers;
  final int? hunterRank;

  /// Los objetivos repetidos (p. ej. dos Ajarakan) se suman en una sola entrada.
  factory MissionObjective.fromJson(Map<String, dynamic> json) {
    final counts = <int, int>{};
    final target = json['target'];
    if (target is Map && target['kind'] == 'monster') {
      for (final v in (target['values'] as List? ?? const [])
          .cast<Map<String, dynamic>>()) {
        final id = v['monster_id'] as int;
        counts[id] = (counts[id] ?? 0) + ((v['count'] as int?) ?? 1);
      }
    }
    final req = json['requirements'] as Map? ?? const {};
    return MissionObjective(
      kind: ObjectiveKind.parse(json['kind']),
      targets: [
        for (final e in counts.entries)
          MonsterTarget(monsterGameId: e.key, count: e.value)
      ],
      stageGameId: json['location'] as int,
      maxPlayers: (req['max_players'] as int?) ?? 4,
      hunterRank: req['hunter_rank'] as int?,
    );
  }
}

class MissionItemReward {
  const MissionItemReward(
      {required this.itemGameId, required this.amount, required this.chance});
  final int itemGameId;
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

  factory MissionRewards.fromJson(Map<String, dynamic> json) => MissionRewards(
        zenny: (json['zenny'] as int?) ?? 0,
        hunterRankPoints: (json['hunter_rank_points'] as int?) ?? 0,
        guildPoints: (json['guild_points'] as int?) ?? 0,
        items: [
          for (final i in (json['items'] as List? ?? const [])
              .cast<Map<String, dynamic>>())
            MissionItemReward(
              itemGameId: i['item_id'] as int,
              amount: (i['amount'] as int?) ?? 1,
              chance: (i['chance'] as int?) ?? 100,
            )
        ],
      );
}

class Mission {
  const Mission({
    required this.gameId,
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

  /// No es único por sí solo: la clave es ([gameId], [kind]).
  final int gameId;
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

  /// Una misión con objetivo de caza (las de «habla con X» no lo tienen).
  bool get hasObjective => objective != null;

  /// Null si el tipo es desconocido (un tipo nuevo del merger no rompe la app).
  static Mission? tryFromJson(Map<String, dynamic> json, String lang) {
    final kind = MissionKind.tryParse(json['kind']);
    if (kind == null) return null;
    final obj = json['objective'];
    final rew = json['rewards'];
    return Mission(
      gameId: json['game_id'] as int,
      kind: kind,
      title: localizedText(json['title'], lang),
      description: localizedText(json['description'], lang),
      sort: (json['sort'] as int?) ?? 0,
      clientName: json['client_name'] == null
          ? null
          : localizedText(json['client_name'], lang),
      level: json['level'] as int?,
      timeLimitMinutes: json['time_limit_minutes'] as int?,
      lives: json['lives'] as int?,
      chapter: MissionChapter.fromJson(json['chapter']),
      tasks: [
        for (final t in (json['tasks'] as List? ?? const [])
            .cast<Map<String, dynamic>>())
          localizedText(t['label'], lang)
      ],
      objective:
          obj is Map<String, dynamic> ? MissionObjective.fromJson(obj) : null,
      rewards:
          rew is Map<String, dynamic> ? MissionRewards.fromJson(rew) : null,
    );
  }

  /// Lee el JSON del merger: descarta tipos desconocidos y las copias
  /// (mismo [gameId] y [kind], que solo difieren en `sort`).
  static List<Mission> listFromJson(List<dynamic> json, String lang) {
    final seen = <(int, MissionKind)>{};
    final out = <Mission>[];
    for (final e in json) {
      final m = tryFromJson(e as Map<String, dynamic>, lang);
      if (m != null && seen.add((m.gameId, m.kind))) out.add(m);
    }
    return out;
  }
}
