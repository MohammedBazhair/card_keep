import 'dart:io';
import 'package:card_keep/core/constants/app_constants.dart';
import 'package:card_keep/core/constants/db_queries.dart';
import 'package:card_keep/core/constants/log.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'local_database_service.dart';

final localDatabaseProvider = Provider<LocalDatabaseServiceImpl>((ref) {
  throw Exception('');
});

Future<Override> getOverrideDatabase() async {
  final db = await _initDatabase();
  final value = LocalDatabaseServiceImpl(db);
  return localDatabaseProvider.overrideWithValue(value);
}

Future<Database> _initDatabase() async {
  final dbPath = await getDatabaseFilePath();
  Logger.log(message: 'Database path: $dbPath');

  if (Platform.isWindows) {
    final winDb = await databaseFactory.openDatabase(
      dbPath,
      options: OpenDatabaseOptions(version: 1, onCreate: _onCreate),
    );
    return winDb;
  }

  final androidDb = await openDatabase(dbPath, version: 1, onCreate: _onCreate);

  return androidDb;
}

Future<String> getDatabaseFilePath() async {
  try {
    if (!kDebugMode) {
      final dbPath = await getDatabasesPath();
      return join(dbPath, AppConstants.databaseName);
    }
    final dbPath = await getExternalStorageDirectory();
    if (dbPath == null) throw Exception();
    return join(dbPath.path, AppConstants.databaseName);
  } catch (e) {
    final dbPath = await getDatabasesPath();
    return join(dbPath, AppConstants.databaseName);
  }
}

Future<void> _onCreate(Database db, int version) async {
  await db.execute(DbQueries.createTableNetworksQuery);

  await db.execute(DbQueries.createTableInternetCardsQuery);

  await db.execute(DbQueries.createIndexesQuery);

    // Account and devices
  await db.execute(DbQueries.createTableLocalAccountQuery);
  await db.execute(DbQueries.createTableSyncDevicesQuery);
  await db.execute(DbQueries.createTableLocalDeviceQuery);

  // Sync tables
  await db.execute(DbQueries.createTableSyncChangesQuery);
  await db.execute(DbQueries.createTableSyncChangeReceiptsQuery);

  // Indexes
  await db.execute(DbQueries.createIndexesQuery);
  await db.execute(DbQueries.createSyncIndexesQuery);
}
