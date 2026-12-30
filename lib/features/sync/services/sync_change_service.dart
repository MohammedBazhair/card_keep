import 'package:card_keep/core/database/init_local_data_base.dart';
import 'package:card_keep/core/database/local_database_service.dart';
import 'package:card_keep/features/sync/models/sync_change_receipt.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/db_columns.dart';
import '../../../core/constants/db_tables.dart';
import '../models/sync_change.dart';

final syncChangeServiceProvider = Provider<SyncChangeService>((ref) {
  return SyncChangeService(ref.watch(localDatabaseProvider));
});

class SyncChangeService {
  final LocalDatabaseService _localDb;

  SyncChangeService(this._localDb);

  /// تسجيل تغيير جديد.
  Future<void> recordChange(SyncChange change) async {
    await _localDb.insertRow(map: change.toMap(), table: DbTables.syncChanges);
  }

  /// جلب التغييرات الموجودة بعد تاريخ معين.
  Future<List<SyncChange>> getChangesAfter(DateTime date) async {
    final result = await _localDb.readRows(
      table: DbTables.syncChanges,
      where: '${DbColumns.changedAt} > ?',
      whereArgs: [date.toUtc().toIso8601String()],
      orderBy: '${DbColumns.changedAt} ASC',
    );

    return result.map(SyncChange.fromMap).toList();
  }

  /// جلب التغييرات التي لم يستلمها جهاز معين.
  Future<List<SyncChange>> getChangesNotReceivedBy(String deviceId) async {
    final result = await _localDb.query(
      sql:
          '''
      SELECT sc.*
      FROM ${DbTables.syncChanges} AS sc
      WHERE NOT EXISTS (
        SELECT 1
        FROM ${DbTables.syncChangeReceipts} AS scr
        WHERE scr.${DbColumns.changeId} = sc.${DbColumns.changeId}
          AND scr.${DbColumns.deviceId} = ?
      )
      ORDER BY sc.${DbColumns.changedAt} ASC
      ''',
      arguments: [deviceId],
    );

    return result.map(SyncChange.fromMap).toList();
  }

  /// تسجيل استلام جهاز لتغيير معين.
  Future<void> recordReceipt({
    required String deviceId,
    required String changeId,
  }) async {
    final syncChangeReceipt = SyncChangeReceipt(
      deviceId: deviceId,
      changeId: changeId,
      receivedAt: DateTime.now(),
    );

    await _localDb.insertRow(
      table: DbTables.syncChangeReceipts,
      map: syncChangeReceipt.toMap(),
    );
  }

  /// التحقق هل التغيير موجود مسبقاً.
  Future<bool> changeExists(String changeId) async {
    final result = await _localDb.readRow(
      id: changeId,
      column: DbColumns.changeId,
      table: DbTables.syncChanges,
    );

    return result.isNotEmpty;
  }

  /// استلام تغيير من جهاز آخر وتسجيله محلياً.
  Future<bool> receiveChange(SyncChange change) async {
    final exists = await changeExists(change.changeId);

    if (exists) return false;

    await _localDb.insertRow(map: change.toMap(), table: DbTables.syncChanges);

    return true;
  }
}
