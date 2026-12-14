import 'package:warframe_drop_data/src/models/models.dart';

extension RotationsExtensions<T extends ItemDrop> on Rotations<T> {
  /// Add a reward in the given [Rotations]
  void addReward(String rotation, T reward) {
    return switch (rotation.toUpperCase()) {
      'A' => a.add(reward),
      'B' => b.add(reward),
      'C' => c.add(reward),
      _ => throw Exception('Rotation $rotation is not valid.'),
    };
  }

  /// Get a rotation from string
  List<T> fetchRotation(String rotation) {
    return switch (rotation.toUpperCase()) {
      'A' => a,
      'B' => b,
      'C' => c,
      _ => throw Exception('Rotation $rotation is not valid.'),
    };
  }
}

/// Helper functions to use [Planet] and its list of nodes
extension PlanetExtension on Planet {
  /// Get an array of reward pools for a specfic node
  Iterable<RegionRewardPool> findRewardPools(String node) sync* {
    for (final n in nodes) {
      // use contain to also add any extra or cache reward pools for railjack nodes
      if (!n.name.contains(node)) continue;
      yield n;
    }
  }
}

extension DropDataExtension on DropData {
  List<DropSlim> minimize() => [
    ..._minMisRewards(),
    ..._minQuestRewards(),
    ..._minBPRewards(),
    ..._minBounty(),
    ..._minAvatar(),
  ];

  List<DropSlim> _minMisRewards() {
    return missionRewards
        .map((planet) {
          final rewards = <DropSlim>[];

          for (final node in planet.nodes) {
            final nodeRewards = switch (node) {
              SingleRewardPool(:final name, :final rewards) => rewards.map(
                (r) => DropSlim(place: '$name (${planet.name})', item: r.item, rarity: r.rarity, chance: r.chance),
              ),
              MultiRewardPool(:final name, :final rewards) => _mapRotations('$name (${planet.name})', rewards),
            };

            rewards.addAll(nodeRewards);
          }

          return rewards;
        })
        .fold(<DropSlim>[], (prev, curr) => prev..addAll(curr));
  }

  List<DropSlim> _minQuestRewards() {
    return questRewards
        .map((q) => _mapRotations(q.quest, q.rewards))
        .fold(<DropSlim>[], (prev, curr) => prev..addAll(curr));
  }

  List<DropSlim> _minBPRewards() {
    return blueprintDrops
        .map((bp) {
          final drops = <DropSlim>[];
          for (final enemy in bp.enemies) {
            // TODO(Orn): Missing enemyItemDropChance https://github.com/WFCD/warframe-drop-data/blob/470842072676eb07f817a6b46091252268b03a2a/lib/utils.js#L132
            drops.add(DropSlim(place: enemy.item, item: bp.name, rarity: enemy.rarity, chance: enemy.chance));
          }

          return drops;
        })
        .fold(<DropSlim>[], (prev, curr) => prev..addAll(curr));
  }

  List<DropSlim> _minBounty() {
    return bountyRewardTables
        .map((bounty) => _mapRotations(bounty.level, bounty.rewards))
        .fold(<DropSlim>[], (prev, curr) => prev..addAll(curr))
        .toList();
  }

  List<DropSlim> _minAvatar() {
    final sources = [
      ...modsByAvatar,
      ...sigilsByAvatar,
      ...modsByAvatar,
      ...resourcesByAvatar,
      ...additionalItemsByAvatar,
    ];

    final drops = <DropSlim>[];

    for (final source in sources) {
      for (final item in source.items) {
        drops.add(
          DropSlim(
            place: source.name,
            item: item.item,
            rarity: item.rarity,
            chance: double.parse(
              ((item.chance / 100) * (source.dropChance / 100) * 100).toStringAsFixed(2),
            ), // This one may be very wrong
          ),
        );
      }
    }

    return drops;
  }

  List<DropSlim> _mapRotations(String mission, Rotations rotations) {
    return [
      ...rotations.a.map(
        (r) => DropSlim(place: '$mission, Rotation A', item: r.item, rarity: r.rarity, chance: r.chance),
      ),
      ...rotations.b.map(
        (r) => DropSlim(place: '$mission, Rotation B', item: r.item, rarity: r.rarity, chance: r.chance),
      ),
      ...rotations.c.map(
        (r) => DropSlim(place: '$mission, Rotation C', item: r.item, rarity: r.rarity, chance: r.chance),
      ),
    ];
  }
}
