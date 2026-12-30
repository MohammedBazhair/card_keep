import 'package:card_keep/core/database/init_local_data_base.dart';
import 'package:card_keep/core/database/local_database_service.dart';
import 'package:card_keep/features/sync/models/sync_enums.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/db_columns.dart';
import '../../../core/constants/db_tables.dart';
import '../models/sync_change.dart';
import '../services/sync_change_service.dart';
import 'device_service.dart';

final syncApplyServiceProvider = Provider<SyncApplyService>((ref) {
  final deviceService = ref.watch(deviceServiceProvider);
  final syncChangeService = ref.watch(syncChangeServiceProvider);
  final localDb = ref.watch(localDatabaseProvider);

  return SyncApplyService(localDb, syncChangeService, deviceService);
});

class SyncApplyService {
  SyncApplyService(this._localDb, this._syncChangeService, this._deviceService);

  final LocalDatabaseService _localDb;
  final SyncChangeService _syncChangeService;
  final DeviceService _deviceService;

  /// تطبيق تغيير وارد من جهاز آخر.
  ///
  /// يعيد true إذا تم تطبيق التغيير.
  /// يعيد false إذا كان التغيير قد استُقبل سابقاً.
  Future<bool> applyChange({
    required SyncChange change,
    required String currentDeviceId,
  }) async {
    // منع الجهاز من تطبيق تغيير أنشأه بنفسه.
    if (change.originDeviceId == currentDeviceId) {
      return false;
    }

    // التحقق من الجهاز الذي أنشأ التغيير.
   await _validateTrustedDevice(change.originDeviceId);

    final exists = await _syncChangeService.changeExists(change.changeId);

    if (exists) return false;

    // تطبيق التغيير على الجدول المناسب.
    final isChangeApplied = await switch (change.tableName) {
      DbTables.networks => _applyNetworkChange(change),

      DbTables.internetCards => _applyInternetCardChange(change),

      _ => throw UnsupportedError('Unsupported table: ${change.tableName}'),
    };

    if (!isChangeApplied) return false;

    // حفظ التغيير في سجل المزامنة.
    await _syncChangeService.recordChange(change);

    // تسجيل أن الجهاز الحالي استلم التغيير.
    await _syncChangeService.recordReceipt(
      deviceId: currentDeviceId,
      changeId: change.changeId,
    );

    return true;
  }

  /// التحقق من أن الجهاز موجود ولم يتم إلغاء الثقة به.
  Future<void> _validateTrustedDevice(String deviceId) async {
     final originDevice = await _deviceService.getDevice(deviceId);

    if (originDevice == null || originDevice.isRevoked) {
      throw StateError('Untrusted or revoked origin device.');
    }
  }

  /// تطبيق تغيير على جدول الشبكات.
  Future<bool> _applyNetworkChange(SyncChange change) async {
    return _applyRecord(tableName: DbTables.networks, change: change);
  }

  /// تطبيق تغيير على جدول البطاقات.
  Future<bool> _applyInternetCardChange(SyncChange change) async {
    return _applyRecord(tableName: DbTables.internetCards, change: change);
  }

  /// تطبيق عملية الإضافة أو التعديل أو الحذف.
  Future<bool> _applyRecord({
    required String tableName,
    required SyncChange change,
  }) async {
    switch (change.operation) {
      case SyncOperation.insert:
        return _insertRecord(tableName: tableName, payload: change.payload);
      case SyncOperation.update:
        return _updateRecord(
          tableName: tableName,
          recordId: change.recordId,
          payload: change.payload,
        );

      case SyncOperation.delete:
        return _softDeleteRecord(
          tableName: tableName,
          recordId: change.recordId,
          updatedAtIso: change.payload[DbColumns.updatedAt],
        );
    }
  }

  Future<bool> _insertRecord({
    required String tableName,
    required Map<String, dynamic> payload,
  }) async {
    final affectedRowId = await _localDb.insertRow(
      map: payload,
      table: tableName,
    );

    return affectedRowId >= 1;
  }

  Future<bool> _updateRecord({
    required String tableName,
    required String recordId,
    required Map<String, dynamic> payload,
  }) async {
    final affectedRowId = await _localDb.update(
      updated: payload,
      value: recordId,
      column: DbColumns.id,
      table: tableName,
    );

    return affectedRowId >= 1;
  }

  Future<bool> _softDeleteRecord({
    required String tableName,
    required String recordId,
    String? updatedAtIso,
  }) async {
    final dateNowIso = DateTime.now().toUtc().toIso8601String();

    final updated = {
      DbColumns.isDeleted: 1,
      DbColumns.updatedAt: updatedAtIso ?? dateNowIso,
    };

    final affectedRowId = await _localDb.update(
      updated: updated,
      value: recordId,
      column: DbColumns.id,
      table: tableName,
    );

    return affectedRowId >= 1;
  }
}
