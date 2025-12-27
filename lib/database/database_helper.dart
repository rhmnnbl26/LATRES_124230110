import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/amiibo_model.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('amiibo_favorites.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    const idType = 'TEXT PRIMARY KEY';
    const textType = 'TEXT NOT NULL';
    const textTypeNullable = 'TEXT';

    await db.execute('''
      CREATE TABLE favorites (
        id $idType,
        head $textType,
        tail $textType,
        name $textType,
        gameSeries $textType,
        character $textType,
        type $textType,
        amiiboSeries $textType,
        image $textType,
        releaseAu $textTypeNullable,
        releaseEu $textTypeNullable,
        releaseJp $textTypeNullable,
        releaseNa $textTypeNullable
      )
    ''');
  }

  // Add to favorites
  Future<void> addToFavorites(AmiiboModel amiibo) async {
    final db = await database;
    final data = amiibo.toMap();
    data['id'] = amiibo.id;

    await db.insert(
      'favorites',
      data,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Remove from favorites
  Future<void> removeFromFavorites(String id) async {
    final db = await database;
    await db.delete(
      'favorites',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Check if amiibo is in favorites
  Future<bool> isFavorite(String id) async {
    final db = await database;
    final result = await db.query(
      'favorites',
      where: 'id = ?',
      whereArgs: [id],
    );
    return result.isNotEmpty;
  }

  // Get all favorites
  Future<List<AmiiboModel>> getAllFavorites() async {
    final db = await database;
    final result = await db.query('favorites');

    return result.map((json) => AmiiboModel.fromMap(json)).toList();
  }

  // Clear all favorites
  Future<void> clearAllFavorites() async {
    final db = await database;
    await db.delete('favorites');
  }

  // Close database
  Future close() async {
    final db = await database;
    db.close();
  }
}
