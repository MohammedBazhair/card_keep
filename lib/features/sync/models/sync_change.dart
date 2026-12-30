
import 'dart:convert';

import '../../../../core/constants/db_columns.dart';
import 'sync_enums.dart';

/// هذا Model يمثل أي تغيير يحدث في بيانات التطبيق.
/// مثلاً:
/// - إضافة بطاقة.
/// - تعديل سعر بطاقة.
/// - حذف شبكة.




class SyncChange {
  const SyncChange({
    required this.changeId,
    required this.originDeviceId,
    required this.tableName,
    required this.recordId,
    required this.operation,
    required this.payload,
    required this.changedAt,
  });

  factory SyncChange.fromMap(Map<String, dynamic> map) {
    return SyncChange(
      changeId: map[DbColumns.changeId] as String,
      originDeviceId: map[DbColumns.originDeviceId] as String,
      tableName: map[DbColumns.tableName] as String,
      recordId: map[DbColumns.recordId] as String,
      operation: SyncOperation.fromDb(map[DbColumns.operation] as String),
      payload: Map<String, dynamic>.from(
        jsonDecode(map[DbColumns.payload] as String) as Map,
      ),
      changedAt: DateTime.parse(map[DbColumns.changedAt] as String),
    );
  }

  final String changeId;
  final String originDeviceId;
  final String tableName;
  final String recordId;
  final SyncOperation operation;
  final Map<String, dynamic> payload;
  final DateTime changedAt;

  Map<String, dynamic> toMap() {
    return {
      DbColumns.changeId: changeId,
      DbColumns.originDeviceId: originDeviceId,
      DbColumns.tableName: tableName,
      DbColumns.recordId: recordId,
      DbColumns.operation: operation.toDb(),
      DbColumns.payload: jsonEncode(payload),
      DbColumns.changedAt: changedAt.toUtc().toIso8601String(),
    };
  }
}
