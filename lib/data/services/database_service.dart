import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

/// Opens the local SQLite database (created on first launch).
Future<Database> openSpendlyDatabase() async {
  return openDatabase(
    join(await getDatabasesPath(), 'spendly.db'),
    version: 1,
    onCreate: (db, version) => db.execute(
      'CREATE TABLE expenses('
      'id INTEGER PRIMARY KEY AUTOINCREMENT, '
      'title TEXT NOT NULL, amount_cents INTEGER NOT NULL, '
      'category TEXT NOT NULL, date TEXT NOT NULL)',
    ),
  );
}
