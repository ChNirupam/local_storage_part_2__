import 'package:sqflite/sqflite.dart';
import '../db/database_helper.dart';
import '../models/card_model.dart';

class CardRepository {
  final dbHelper = DatabaseHelper.instance;

  Future<List<CardModel>> getCardsByFolder(int folderId) async {
    final db = await dbHelper.database;
    final result =
        await db.query('cards', where: 'folderId = ?', whereArgs: [folderId]);
    return result.map((e) => CardModel.fromMap(e)).toList();
  }

  Future<void> insertCard(CardModel card) async {
    final db = await dbHelper.database;
    await db.insert('cards', card.toMap());
  }

  Future<void> deleteCard(int id) async {
    final db = await dbHelper.database;
    await db.delete('cards', where: 'id = ?', whereArgs: [id]);
  }
}
