import 'package:card_keep/core/constants/db_columns.dart';

import '../../../core/enums/data_unit.dart';
import '../../../core/enums/validity_unit.dart';

class InternetCard {
  final String id;
  final String networkId;
  final String code;
  final int price;

  final int dataAmount;
  final DataUnit dataUnit;

  final int validityValue;
  final ValidityUnit validityUnit;

  final DateTime createdAt;
  final DateTime updatedAt;

  final bool isDeleted;

  const InternetCard({
    required this.id,
    required this.networkId,
    required this.code,
    required this.price,
    required this.dataAmount,
    required this.dataUnit,
    required this.validityValue,
    required this.validityUnit,
    required this.createdAt,
    required this.updatedAt,
    this.isDeleted = false,
  });

  factory InternetCard.fromMap(Map<String, dynamic> map) {
    return InternetCard(
      id: map[DbColumns.id] as String,
      networkId: map[DbColumns.networkId] as String,
      code: map[DbColumns.code] as String,
      price: map[DbColumns.price] as int,

      dataAmount: map[DbColumns.dataAmount] as int,
      dataUnit: DataUnit.fromDb(map[DbColumns.dataUnit] as String),

      validityValue: map[DbColumns.validityValue] as int,
      validityUnit: ValidityUnit.fromDb(map[DbColumns.validityUnit] as String),

      createdAt: DateTime.parse(map[DbColumns.createdAt] as String),
      updatedAt: DateTime.parse(map[DbColumns.updatedAt] as String),
      isDeleted: (map[DbColumns.isDeleted] as int) == 1,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      DbColumns.id: id,
      DbColumns.networkId: networkId,
      DbColumns.code: code,
      DbColumns.price: price,

      DbColumns.dataAmount: dataAmount,
      DbColumns.dataUnit: dataUnit.toDb(),

      DbColumns.validityValue: validityValue,
      DbColumns.validityUnit: validityUnit.toDb(),

      DbColumns.createdAt: createdAt.toIso8601String(),
      DbColumns.updatedAt: updatedAt.toIso8601String(),
      DbColumns.isDeleted: isDeleted ? 1 : 0,
    };
  }

  InternetCard copyWith({
    String? id,
    String? networkId,
    String? code,
    int? price,
    int? dataAmount,
    DataUnit? dataUnit,
    int? validityValue,
    ValidityUnit? validityUnit,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isDeleted,
  }) {
    return InternetCard(
      id: id ?? this.id,
      networkId: networkId ?? this.networkId,
      code: code ?? this.code,
      price: price ?? this.price,
      dataAmount: dataAmount ?? this.dataAmount,
      dataUnit: dataUnit ?? this.dataUnit,
      validityValue: validityValue ?? this.validityValue,
      validityUnit: validityUnit ?? this.validityUnit,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isDeleted: isDeleted ?? this.isDeleted,
    );
  }
}
