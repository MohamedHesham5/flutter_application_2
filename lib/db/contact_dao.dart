import '../models/contact.dart';
import 'app_database.dart';

class ContactDao {
  static const table = 'contacts';

  Future<List<Contact>> getAll() async {
    final db = await AppDatabase.instance.database;
    final rows = await db.query(table, orderBy: 'id DESC');
    return rows.map((e) => Contact.fromMap(e)).toList();
  }

  Future<Contact> insert(Contact c) async {
    final db = await AppDatabase.instance.database;
    final id = await db.insert(table, c.toMap());
    return c.copyWith(id: id);
  }

  Future<int> update(Contact c) async {
    final db = await AppDatabase.instance.database;
    return db.update(table, c.toMap(), where: 'id = ?', whereArgs: [c.id]);
  }

  Future<int> delete(int id) async {
    final db = await AppDatabase.instance.database;
    return db.delete(table, where: 'id = ?', whereArgs: [id]);
  }
}
