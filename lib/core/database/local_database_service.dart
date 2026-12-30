import 'package:sqflite_common_ffi/sqflite_ffi.dart';

typedef RowList = List<Map<String, dynamic>>;

abstract interface class LocalDatabaseService  {
  Batch createBatch();

  Future<int> insertRow({
    required Map<String, dynamic> map,
    required String table,
    ConflictAlgorithm? conflictAlgorithm,
  });

  Future<void> insertRows({required RowList rows, required String table});

  Future<Map<String, dynamic>> readRow({
    required String id,
    required String column,
    required String table,
  });

  Future<List<Map<String, dynamic>>> readRowsWhere({
    required String table,
    required Map<String, Object> filters,
  });

  Future<List<Map<String, dynamic>>> readRows({
    required String table,
    String? orderBy,
    String? where,
    List<Object?>? whereArgs,
  });

  Future<int> update({
    required Map<String, dynamic> updated,
    required dynamic value,
    required String column,
    required String table,
  });

  Future<int> updateMany({
    required Map<String, dynamic> updated,
    required String column,
    required List<String> valuesIn,
    required String table,
  });

  Future<int> delete({
    required String id,
    required String column,
    required String table,
  });

  Future<int> deleteWhere({
    required String table,
    required Map<String, Object> filters,
  });

  Future<List<Map<String, dynamic>>> query({
    required String sql,
    List<Object?>? arguments,
  });
}

class LocalDatabaseServiceImpl implements LocalDatabaseService {
  LocalDatabaseServiceImpl(this._database);
  final Database _database;

  @override
  Batch createBatch() => _database.batch();

  @override
  Future<int> insertRow({
    required Map<String, dynamic> map,
    required String table,
    ConflictAlgorithm? conflictAlgorithm,
  }) {
    return _database.insert(table, map, conflictAlgorithm: conflictAlgorithm);
  }

  @override
  Future<Map<String, dynamic>> readRow({
    required String id,
    required String column,
    required String table,
  }) async {
    final result = await _database.query(
      table,
      where: '$column = ?',
      whereArgs: [id],
      limit: 1,
    );
    return result.elementAtOrNull(0) ?? {};
  }

  @override
  Future<List<Map<String, dynamic>>> readRows({
    required String table,
    String? orderBy,
    String? where,
    List<Object?>? whereArgs,
  }) {
    return _database.query(
      table,
      orderBy: orderBy,
      where: where,
      whereArgs: whereArgs,
    );
  }

  @override
  Future<List<Map<String, dynamic>>> query({
    required String sql,
    List<Object?>? arguments,
  }) {
    return _database.rawQuery(sql, arguments);
  }

  @override
  Future<int> updateMany({
    required Map<String, dynamic> updated,
    required String column,
    required List<dynamic> valuesIn,
    required String table,
  }) async {
    if (valuesIn.isEmpty) return 0;
    final placeholders = List.filled(valuesIn.length, '?').join(',');

    return _database.update(
      table,
      updated,
      where: '$column IN ($placeholders)',
      whereArgs: valuesIn,
    );
  }

  @override
  Future<int> update({
    required Map<String, dynamic> updated,
    required dynamic value,
    required String column,
    required String table,
  }) {
    return _database.update(
      table,
      updated,
      where: '$column = ?',
      whereArgs: [value],
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<int> delete({
    required String id,
    required String column,
    required String table,
  }) {
    return _database.delete(table, where: '$column = ?', whereArgs: [id]);
  }

  @override
  Future<int> deleteWhere({
    required String table,
    required Map<String, Object> filters,
  }) {
    final whereClause = filters.entries
        .map((e) => '${e.key} = ?')
        .join(' AND ');

    return _database.delete(
      table,
      where: whereClause,
      whereArgs: filters.values.toList(),
    );
  }

  @override
  Future<List<Map<String, dynamic>>> readRowsWhere({
    required String table,
    required Map<String, Object> filters,
  }) {
    final whereClause = filters.entries
        .map((e) => '${e.key} = ?')
        .join(' AND ');
    return _database.rawQuery(
      'SELECT * FROM $table WHERE $whereClause',
      filters.values.toList(),
    );
  }

  @override
  Future<void> insertRows({
    required RowList rows,
    required String table,
  }) async {
    final batch = _database.batch();

    for (final map in rows) {
      batch.insert(table, map, conflictAlgorithm: ConflictAlgorithm.replace);
    }

    await batch.commit(noResult: true);
  }
}
