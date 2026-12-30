

import '../../../../core/constants/db_columns.dart';

/// يمثل تأكيد أن جهازًا معينًا استلم تغييرًا معينًا.

class SyncChangeReceipt {
  const SyncChangeReceipt({
    required this.deviceId,
    required this.changeId,
    required this.receivedAt,
  });

  factory SyncChangeReceipt.fromMap(Map<String, dynamic> map) {
    return SyncChangeReceipt(
      deviceId: map[DbColumns.deviceId] as String,
      changeId: map[DbColumns.changeId] as String,
      receivedAt: DateTime.parse(map[DbColumns.receivedAt] as String),
    );
  }

  final String deviceId;
  final String changeId;
  final DateTime receivedAt;

  Map<String, dynamic> toMap() {
    return {
      DbColumns.deviceId: deviceId,
      DbColumns.changeId: changeId,
      DbColumns.receivedAt: receivedAt.toUtc().toIso8601String(),
    };
  }
}
