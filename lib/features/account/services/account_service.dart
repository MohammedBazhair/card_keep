import 'package:card_keep/core/database/init_local_data_base.dart';
import 'package:card_keep/core/database/local_database_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/db_columns.dart';
import '../../../core/constants/db_tables.dart';
import '../models/local_account.dart';


final accountServiceProvider = Provider<AccountService>((ref) {
  return AccountService(ref.watch(localDatabaseProvider));
});

class AccountService {
  AccountService(this._localDb);

  final LocalDatabaseService _localDb;

  /// الحصول على الحساب المحلي الوحيد.
  Future<LocalAccount?> getAccount() async {
    final result = await _localDb.readRow(
      id: '1',
      column: DbColumns.id,
      table: DbTables.localAccount,
    );

    if (result.isEmpty) return null;

    return LocalAccount.fromMap(result);
  }

  /// إنشاء الحساب لأول مرة.
  Future<void> createAccount(LocalAccount account) async {
    await _localDb.insertRow(
      map: account.toMap(),
      table: DbTables.localAccount,
    );
  }

  /// تحديث اسم الحساب.
  Future<void> updateDisplayName(String displayName) async {
    await _localDb.update
    (
updated:  {DbColumns.displayName: displayName},
table: 
      DbTables.localAccount,
     column: DbColumns.id,
     value: 1,
    );
  }
}
