import '../constants/db_tables.dart';
import '../constants/db_columns.dart';

class DbQueries {
  DbQueries._();

  static const createTableNetworksQuery =
      '''
    CREATE TABLE IF NOT EXISTS ${DbTables.networks} (
      ${DbColumns.id} TEXT PRIMARY KEY,
      ${DbColumns.name} TEXT NOT NULL UNIQUE,
      ${DbColumns.createdAt} TEXT NOT NULL,
      ${DbColumns.isActive} INTEGER NOT NULL DEFAULT 1
        CHECK (${DbColumns.isActive} IN (0, 1))
    );
  ''';

  static const createTableInternetCardsQuery =
      '''
  CREATE TABLE IF NOT EXISTS ${DbTables.internetCards} (
    ${DbColumns.id} TEXT PRIMARY KEY,

    ${DbColumns.networkId} TEXT NOT NULL
      REFERENCES ${DbTables.networks}(${DbColumns.id})
      ON DELETE RESTRICT,

    ${DbColumns.code} TEXT NOT NULL,

    ${DbColumns.price} INTEGER NOT NULL
      CHECK (${DbColumns.price} >= 0),

    ${DbColumns.dataAmount} INTEGER NOT NULL
      CHECK (${DbColumns.dataAmount} > 0),

    ${DbColumns.dataUnit} TEXT NOT NULL
      CHECK (${DbColumns.dataUnit} IN ('gb', 'mb')),

    ${DbColumns.validityValue} INTEGER NOT NULL
      CHECK (${DbColumns.validityValue} > 0),

    ${DbColumns.validityUnit} TEXT NOT NULL
      CHECK (${DbColumns.validityUnit} IN ('month', 'day')),

    ${DbColumns.createdAt} TEXT NOT NULL,
    ${DbColumns.updatedAt} TEXT NOT NULL,

    UNIQUE (${DbColumns.networkId}, ${DbColumns.code})
  );
''';

  static const createIndexesQuery =
      '''
    CREATE INDEX IF NOT EXISTS idx_cards_network_id
    ON ${DbTables.internetCards} (${DbColumns.networkId});

    CREATE INDEX IF NOT EXISTS idx_cards_created_at
    ON ${DbTables.internetCards} (${DbColumns.createdAt});

    CREATE INDEX IF NOT EXISTS idx_cards_price
    ON ${DbTables.internetCards} (${DbColumns.price});
  ''';
}
