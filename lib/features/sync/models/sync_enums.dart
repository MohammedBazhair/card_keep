enum DevicePlatform {
  android,
  windows;

  static DevicePlatform fromDb(String value) {
    return DevicePlatform.values.byName(value);
  }

  String toDb() => name;
}


enum SyncOperation {
  insert,
  update,
  delete;

  static SyncOperation fromDb(String value) {
    return SyncOperation.values.byName(value);
  }

  String toDb() => name;
}
