import '../../../../core/constants/db_columns.dart';

/// يمثل الحساب الشخصي الموجود على الجهاز.
class LocalAccount {
  const LocalAccount({
    required this.accountId,
    required this.displayName,
    required this.createdAt,
  });

  factory LocalAccount.fromMap(Map<String, dynamic> map) {
    return LocalAccount(
      accountId: map[DbColumns.accountId] as String,
      displayName: map[DbColumns.displayName] as String,
      createdAt: DateTime.parse(map[DbColumns.createdAt] as String),
    );
  }

  final String accountId;
  final String displayName;
  final DateTime createdAt;

  Map<String, dynamic> toMap() {
    return {
      DbColumns.id: 1,
      DbColumns.accountId: accountId,
      DbColumns.displayName: displayName,
      DbColumns.createdAt: createdAt.toIso8601String(),
    };
  }
}
