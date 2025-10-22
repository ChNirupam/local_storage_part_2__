import 'package:sqflite/sqflite.dart';
import '../db/database_helper.dart';
import '../models/folder_model.dart';

class FolderRepository {
  final dbHelper = DatabaseHelper.instance;

  Future<List<Folder>> getAllFolders() async {
    final db = await dbHelper.database;
    final result = await db.query('folders');
    return result.map((e) => Folder.fromMap(e)).toList();
  }

  Future<void> deleteFolder(int id) async {
    final db = await dbHelper.database;
    await db.transaction((txn) async {
      await txn.delete('cards', where: 'folderId = ?', whereArgs: [id]);
      await txn.delete('folders', where: 'id = ?', whereArgs: [id]);
    });
  }
}
