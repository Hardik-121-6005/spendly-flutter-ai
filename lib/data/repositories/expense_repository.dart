import 'package:sqflite/sqflite.dart';

import '../../domain/models/expense.dart';

/// The only way the app reads or writes expenses.
abstract class ExpenseRepository {
  Future<List<Expense>> getAll();
  Future<void> save(Expense expense);
  Future<void> delete(int id);
}

class SqliteExpenseRepository implements ExpenseRepository {
  SqliteExpenseRepository(this._db);
  final Database _db;

  @override
  Future<List<Expense>> getAll() async {
    final rows = await _db.query('expenses', orderBy: 'date DESC');
    return rows.map(Expense.fromMap).toList();
  }

  @override
  Future<void> save(Expense expense) => _db.insert(
        'expenses',
        expense.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );

  @override
  Future<void> delete(int id) =>
      _db.delete('expenses', where: 'id = ?', whereArgs: [id]);
}
