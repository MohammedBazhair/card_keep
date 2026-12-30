import 'package:card_keep/core/constants/db_columns.dart';

class Network {
  final String id;
  final String name;
  final DateTime createdAt;
  final bool isActive;
  final bool isDeleted;
  final DateTime updatedAt;


  const Network({
    required this.id,
    required this.name,
    required this.createdAt,
    this.isActive = true, this.isDeleted=false, required this.updatedAt,
  });

  // Convert SQLite Map to Network Object
  factory Network.fromMap(Map<String, dynamic> map) {
    return Network(
      id: map[DbColumns.id] as String,
      name: map[DbColumns.name] as String,
      createdAt: DateTime.parse(map[DbColumns.createdAt] as String),
      isActive: (map[DbColumns.isActive] as int) == 1,
      isDeleted: (map[DbColumns.isDeleted] as int) == 1,
      updatedAt: DateTime.parse(map[DbColumns.updatedAt] as String)
    );
  }

  // Convert Network Object to SQLite Map
  Map<String, dynamic> toMap() {
    return {
      DbColumns.id: id,
      DbColumns.name: name,
      DbColumns.createdAt: createdAt.toIso8601String(),
      DbColumns.updatedAt: updatedAt.toIso8601String(),
      DbColumns.isActive: isActive ? 1 : 0,
      DbColumns.isDeleted: isDeleted ? 1 : 0,
    };
  }

  Network copyWith({
    String? id,
    String? name,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isActive,
    bool? isDeleted,
  }) {
    return Network(
      id: id ?? this.id,
      name: name ?? this.name,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isActive: isActive ?? this.isActive,
      isDeleted: isDeleted ?? this.isDeleted,
    );
  }
}
