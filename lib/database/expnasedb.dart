import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class ExpenseImageDB {
  static final ExpenseImageDB instance = ExpenseImageDB._init();
  static Database? _database;

  ExpenseImageDB._init();

  // Get database
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('expense_images.db');
    return _database!;
  }

  // Initialize DB
  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  // Create table
  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE expense_images (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        expenseId TEXT NOT NULL,
        imagePath TEXT NOT NULL
      )
    ''');
  }

  // ✅ Insert image
  Future<void> insertImage({
    required String expenseId,
    required String imagePath,
  }) async {
    final db = await instance.database;

    await db.insert(
      'expense_images',
      {
        'expenseId': expenseId,
        'imagePath': imagePath,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }


  // ✅ Get image by expenseId
  Future<String?> getImagePath(String expenseId) async {
    final db = await instance.database;

    final result = await db.query(
      'expense_images',
      where: 'expenseId = ?',
      whereArgs: [expenseId],
    );

    if (result.isNotEmpty) {
      return result.first['imagePath'] as String;
    }
    return null;
  }

  
  Future<void> deleteImage(String expenseId) async {
    final db = await instance.database;

    await db.delete(
      'expense_images',
      where: 'expenseId = ?',
      whereArgs: [expenseId],
    );
  }

  // ✅ Close DB
  Future close() async {
    final db = await instance.database;
    db.close();
  }
}