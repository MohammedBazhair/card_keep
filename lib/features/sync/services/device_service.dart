import 'package:card_keep/core/database/init_local_data_base.dart';
import 'package:card_keep/core/database/local_database_service.dart';
import 'package:card_keep/features/sync/models/sync_device.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqflite/sqflite.dart';

import '../../../core/constants/db_columns.dart';
import '../../../core/constants/db_tables.dart';
import '../models/local_device.dart';

final deviceServiceProvider = Provider<DeviceService>((ref) {
  return DeviceService(ref.watch(localDatabaseProvider));
});

class DeviceService {
  final LocalDatabaseService _localDb;

  DeviceService(this._localDb);

  /// الحصول على بيانات جهاز معين.
  Future<SyncDevice?> getDevice(String deviceId) async {
    final result = await _localDb.readRow(
      id: deviceId,
      column: DbColumns.deviceId,
      table: DbTables.syncDevices,
    );

    if (result.isEmpty) return null;

    return SyncDevice.fromMap(result);
  }

  /// الحصول على جميع الأجهزة الموثوقة.
  Future<List<SyncDevice>> getAllDevices() async {
    final result = await _localDb.readRows(
      table: DbTables.syncDevices,
      orderBy: '${DbColumns.createdAt} ASC',
    );

    return result.map(SyncDevice.fromMap).toList();
  }

  /// الحصول على الأجهزة التي لم يتم إلغاء الثقة بها.
  Future<List<SyncDevice>> getTrustedDevices() async {
    final result = await _localDb.readRows(
      table: DbTables.syncDevices,
      where: '${DbColumns.revokedAt} IS NULL',
      orderBy: '${DbColumns.createdAt} ASC',
    );

    return result.map(SyncDevice.fromMap).toList();
  }

  /// تسجيل جهاز موثوق جديد.
  Future<void> registerDevice(SyncDevice device) async {
    final existingDevice = await getDevice(device.deviceId);

    if (existingDevice == null) {
      await _localDb.insertRow(
        map: device.toMap(),
        table: DbTables.syncDevices,
        conflictAlgorithm: ConflictAlgorithm.abort,
      );
      return;
    }

    if (existingDevice.isRevoked) {
      throw StateError(
        'This device has been revoked and cannot be registered again.',
      );
    }

    throw StateError('This device is already registered.');
  }

  /// تحديد الجهاز الحالي على هذا التثبيت.
  Future<void> setCurrentDevice(String deviceId) async {
    final device = await getDevice(deviceId);

    if (device == null) {
      throw StateError('Device is not registered.');
    }

    if (device.isRevoked) {
      throw StateError('This device has been revoked.');
    }

    final localDevice = LocalDevice(deviceId: deviceId);

    await _localDb.insertRow(
      map: localDevice.toMap(),
      table: DbTables.localDevice,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// معرفة الجهاز الحالي.
  Future<LocalDevice?> getCurrentDevice() async {
    final result = await _localDb.readRow(
      id: '1',
      column: DbColumns.id,
      table: DbTables.localDevice,
    );

    if (result.isEmpty) return null;

    return LocalDevice.fromMap(result);
  }

  /// تحديث آخر وقت تواصل مع الجهاز.
  Future<void> updateLastSeen(String deviceId) async {
    await _localDb.update(
      updated: {DbColumns.lastSeenAt: DateTime.now().toUtc().toIso8601String()},
      value: deviceId,
      column: DbColumns.deviceId,
      table: DbTables.syncDevices,
    );
  }

  /// إلغاء الثقة بجهاز دون حذفه من قاعدة البيانات.
  Future<void> revokeDevice(String deviceId) async {
    final device = await getDevice(deviceId);

    if (device == null) {
      throw StateError('Device not found.');
    }

    await _localDb.update(
      updated: {DbColumns.revokedAt: DateTime.now().toUtc().toIso8601String()},
      value: deviceId,
      column: DbColumns.deviceId,
      table: DbTables.syncDevices,
    );
  }
}

      

