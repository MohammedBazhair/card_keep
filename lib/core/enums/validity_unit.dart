enum ValidityUnit {
  month,
  day;

  static ValidityUnit fromDb(String value) {
    return ValidityUnit.values.byName(value);
  }

  String toDb() => name;
}
