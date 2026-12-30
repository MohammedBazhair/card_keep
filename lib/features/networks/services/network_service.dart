import 'package:card_keep/core/constants/db_columns.dart';
import 'package:card_keep/core/constants/db_tables.dart';
import 'package:card_keep/core/constants/log.dart';
import 'package:card_keep/core/database/init_local_data_base.dart';
import 'package:card_keep/core/database/local_database_service.dart';
import 'package:card_keep/features/networks/models/network.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final networkServiceProvider = Provider<NetworkService>((ref) {
  final localDb = ref.watch(localDatabaseProvider);

  return NetworkService(localDb);
});

class NetworkService {
  final LocalDatabaseService _localDb;

  NetworkService(this._localDb);

  Future<List<Network>> getNetworks() async {
    final rows = await _localDb.readRows(
      table: DbTables.networks,
      orderBy: '${DbColumns.updatedAt} DESC',
    );

    return rows.map(Network.fromMap).toList();
  }

  Future<Network?> getNetwork(String networkId) async {
    try {
      final map = await _localDb.readRow(
        column: DbColumns.id,
        id: networkId,
        table: DbTables.networks,
      );

      return Network.fromMap(map);
    } catch (e) {
      Logger.log(error: e);
      return null;
    }
  }

  Future<void> insertNetwork(Network network) async {
    final affectedRows = await _localDb.insertRow(
      map: network.toMap(),
      table: DbTables.networks,
    );

    if (affectedRows < 1) {
      throw Exception('لم يتم اضافة شبكة ${network.name} بنجاح');
    }
  }

  Future<void> updateNetwork(Network network) async {
    final updatedMap = network.toMap();

    updatedMap.remove(DbColumns.id);

    final affectedRows = await _localDb.update(
      updated: updatedMap,
      column: DbColumns.id,
      value: network.id,
      table: DbTables.networks,
    );

    if (affectedRows < 1) {
      throw Exception('لم يتم تحديث شبكة ${network.name} بنجاح');
    }
  }

  Future<void> softDeleteNetwork(Network network) async {
    final updatedNetwork = network.copyWith(
      isDeleted: true,
      updatedAt: DateTime.now(),
    );

    final updatedMap = updatedNetwork.toMap();

    updatedMap.remove(DbColumns.id);


    final affectedRows = await _localDb.update(
      updated: updatedMap,
      column: DbColumns.id,
      value: network.id,
      table: DbTables.networks,
    );

    if (affectedRows < 1) {
      throw Exception('لم يتم حذف شبكة ${network.name} بنجاح');
    }
  }
}
