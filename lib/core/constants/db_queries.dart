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
      ${DbColumns.updatedAt} TEXT NOT NULL,
      ${DbColumns.isDeleted} INTEGER NOT NULL DEFAULT 0
        CHECK (${DbColumns.isDeleted} IN (0, 1)),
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

    ${DbColumns.isDeleted} INTEGER NOT NULL DEFAULT 0
        CHECK (${DbColumns.isDeleted} IN (0, 1)),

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

static const createTableLocalAccountQuery =
      '''
  CREATE TABLE IF NOT EXISTS ${DbTables.localAccount} (
    ${DbColumns.id} INTEGER PRIMARY KEY CHECK (id = 1),

    ${DbColumns.accountId} TEXT NOT NULL UNIQUE,
    ${DbColumns.displayName} TEXT NOT NULL,
    ${DbColumns.createdAt} TEXT NOT NULL
  );
''';

static const createTableLocalDeviceQuery =
      '''
  CREATE TABLE IF NOT EXISTS ${DbTables.localDevice} (
    ${DbColumns.id} INTEGER PRIMARY KEY CHECK (id = 1),

    ${DbColumns.deviceId} TEXT NOT NULL UNIQUE
      REFERENCES ${DbTables.syncDevices}(${DbColumns.deviceId})
      ON DELETE RESTRICT
  );
''';

static const createTableSyncDevicesQuery =
      '''
  CREATE TABLE IF NOT EXISTS ${DbTables.syncDevices} (
    ${DbColumns.deviceId} TEXT PRIMARY KEY,

    ${DbColumns.deviceName} TEXT NOT NULL,

    ${DbColumns.platform} TEXT NOT NULL
      CHECK (${DbColumns.platform} IN ('android', 'windows')),

    ${DbColumns.publicKey} TEXT NOT NULL,

    ${DbColumns.createdAt} TEXT NOT NULL,

    ${DbColumns.lastSeenAt} TEXT,

    ${DbColumns.revokedAt} TEXT
  );
''';

static const createTableSyncChangesQuery =
      '''
  CREATE TABLE IF NOT EXISTS ${DbTables.syncChanges} (
    ${DbColumns.changeId} TEXT PRIMARY KEY,
    ${DbColumns.originDeviceId} TEXT NOT NULL,
    ${DbColumns.tableName} TEXT NOT NULL
      CHECK (${DbColumns.tableName} IN (${DbTables.networks}, ${DbTables.internetCards})),
    ${DbColumns.recordId} TEXT NOT NULL,
    ${DbColumns.operation} TEXT NOT NULL
      CHECK (${DbColumns.operation} IN ('insert', 'update', 'delete')),
    ${DbColumns.payload} TEXT NOT NULL,
    ${DbColumns.changedAt} TEXT NOT NULL,
    FOREIGN KEY (${DbColumns.originDeviceId})
      REFERENCES ${DbTables.syncDevices}(${DbColumns.deviceId})
      ON DELETE RESTRICT
  );
''';

static const createTableSyncChangeReceiptsQuery =
      '''
  CREATE TABLE IF NOT EXISTS ${DbTables.syncChangeReceipts} (
    ${DbColumns.deviceId} TEXT NOT NULL
      REFERENCES ${DbTables.syncDevices}(${DbColumns.deviceId})
      ON DELETE RESTRICT,

    ${DbColumns.changeId} TEXT NOT NULL
      REFERENCES ${DbTables.syncChanges}(${DbColumns.changeId})
      ON DELETE RESTRICT,

    ${DbColumns.receivedAt} TEXT NOT NULL,

    PRIMARY KEY (
      ${DbColumns.deviceId},
      ${DbColumns.changeId}
    )
  );
''';

static const createSyncIndexesQuery =
      '''
  CREATE INDEX IF NOT EXISTS idx_sync_changes_origin
  ON ${DbTables.syncChanges} (${DbColumns.originDeviceId});

  CREATE INDEX IF NOT EXISTS idx_sync_changes_record
  ON ${DbTables.syncChanges} (
    ${DbColumns.tableName},
    ${DbColumns.recordId}
  );

  CREATE INDEX IF NOT EXISTS idx_sync_receipts_device
  ON ${DbTables.syncChangeReceipts} (${DbColumns.deviceId});
''';

}
