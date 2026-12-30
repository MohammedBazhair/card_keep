import 'package:card_keep/core/constants/db_columns.dart';
import 'package:card_keep/core/constants/db_tables.dart';
import 'package:card_keep/core/constants/log.dart';
import 'package:card_keep/core/database/init_local_data_base.dart';
import 'package:card_keep/core/database/local_database_service.dart';
import 'package:card_keep/features/cards/models/internet_card.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final carderviceProvider = Provider<CardService>((ref) {
  final localDb = ref.watch(localDatabaseProvider);

  return CardService(localDb);
});

class CardService {
  CardService(this._localDb);

  final LocalDatabaseService _localDb;

  Future<List<InternetCard>> getCards(String networkId) async {
    final rows = await _localDb.readRows(
      where: '${DbColumns.networkId} = ?',
      whereArgs: [networkId],
      table: DbTables.internetCards,
      orderBy: '${DbColumns.updatedAt} DESC',
    );

    return rows.map(InternetCard.fromMap).toList();
  }

  Future<InternetCard?> getCard(String cardId) async {
    try {
      final map = await _localDb.readRow(
        column: DbColumns.id,
        id: cardId,
        table: DbTables.internetCards,
      );

      return InternetCard.fromMap(map);
    } catch (e) {
      Logger.log(error: e);
      return null;
    }
  }

  Future<void> insertCard(InternetCard card) async {
    final affectedRows = await _localDb.insertRow(
      map: card.toMap(),
      table: DbTables.internetCards,
    );

    if (affectedRows < 1) {
      throw Exception('لم يتم اضافة كرت ابو سعر ${card.price} بنجاح');
    }
  }

  Future<void> updateCard(InternetCard card) async {
    final affectedRows = await _localDb.update(
      updated: card.toMap(),
      column: DbColumns.id,
      value: card.id,
      table: DbTables.internetCards,
    );

    if (affectedRows < 1) {
      throw Exception('لم يتم تحديث بيانات الكرت ابو سعر ${card.price} بنجاح');
    }
  }

  Future<void> softDeleteCard(InternetCard card) async {
    final updatedCard = card.copyWith(
      isDeleted: true,
      updatedAt: DateTime.now(),
    );

    final affectedRows = await _localDb.update(
      updated: updatedCard.toMap(),
      column: DbColumns.id,
      value: card.id,
      table: DbTables.internetCards,
    );

    if (affectedRows < 1) {
      throw Exception('لم يتم حذف بيانات الكرت ابو سعر ${card.price} بنجاح');
    }
  }
}
