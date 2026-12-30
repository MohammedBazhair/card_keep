class DbColumns {
  DbColumns._();

  // Common
  static const id = 'id';
  static const createdAt = 'created_at';
  static const updatedAt = 'updated_at';
  static const isDeleted  = 'is_deleted ';

  // Networks
  static const name = 'name';
  static const isActive = 'is_active';

  // Internet Cards
  static const networkId = 'network_id';
  static const code = 'code';
  static const price = 'price';
  static const dataAmount = 'data_amount';
  static const dataUnit = 'data_unit';
  static const validityValue = 'validity_value';
  static const validityUnit = 'validity_unit';

  // Account
  static const accountId = 'account_id';
  static const displayName = 'display_name';

  // Device
  static const deviceId = 'device_id';
  static const deviceName = 'device_name';
  static const platform = 'platform';
  static const publicKey = 'public_key';
  static const revokedAt = 'revoked_at';
  static const lastSeenAt = 'last_seen_at';

  // Sync
  static const changeId = 'change_id';
  static const originDeviceId = 'origin_device_id';
  static const tableName = 'table_name';
  static const recordId = 'record_id';
  static const operation = 'operation';
  static const payload = 'payload';
  static const changedAt = 'changed_at';
  static const receivedAt = 'received_at';

  static const ipAddress = 'ip_address';
  static const port = 'port';
  static const lastSeen = 'last_seen';

  static const requestId = 'request_id';
  static const requestedAt = 'requested_at';
}
