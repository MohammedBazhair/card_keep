enum DataUnit {
  gb,
  mb;


  static DataUnit fromDb(String value) {
    return DataUnit.values.byName(value);
  }

  String toDb() => name;
}
