import 'package:dart_mappable/dart_mappable.dart';
import 'package:warframe_drop_data/src/models/drop.dart';

part 'avatar.mapper.dart';

/// {@template enemy}
/// Represents an enemy and their drops
/// {@endtemplate}
@MappableClass()
class Avatar with AvatarMappable {
  /// {@macro enemy}
  new({required this.id, required this.name, required this.dropChance, required this.items});

  /// Creates an [Avatar] from map
  static const Avatar Function(Map<String, dynamic> map) fromMap = AvatarMapper.fromMap;

  /// Generated ID
  final String id;

  /// Enemy name
  final String name;

  /// Enemy's chances of droping an item
  final double dropChance;

  /// Possible items droped for this avatar drops
  final List<ItemDrop> items;
}
