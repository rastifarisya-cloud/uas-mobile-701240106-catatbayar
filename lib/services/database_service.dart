import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/tagihan.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._init();
  static Database? _database;

  DatabaseService._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('catatbayar.db');
    return _database!;
  }

  Future<Database> _initDB(String fileName) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, fileName);
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE tagihan (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        kategori TEXT NOT NULL,
        nominal INTEGER NOT NULL,
        tanggal_jatuh_tempo TEXT NOT NULL,
        sudah_bayar INTEGER NOT NULL DEFAULT 0,
        catatan TEXT
      )
    ''');
  }

  // CREATE
  Future<int> tambahTagihan(Tagihan tagihan) async {
    final db = await database;
    return await db.insert('tagihan', tagihan.toMap());
  }

  // READ
  Future<List<Tagihan>> ambilSemuaTagihan() async {
    final db = await database;
    final hasil = await db.query('tagihan', orderBy: 'tanggal_jatuh_tempo ASC');
    return hasil.map((map) => Tagihan.fromMap(map)).toList();
  }

  // UPDATE
  Future<int> ubahTagihan(Tagihan tagihan) async {
    final db = await database;
    return await db.update(
      'tagihan',
      tagihan.toMap(),
      where: 'id = ?',
      whereArgs: [tagihan.id],
    );
  }

  // DELETE
  Future<int> hapusTagihan(int id) async {
    final db = await database;
    return await db.delete('tagihan', where: 'id = ?', whereArgs: [id]);
  }
}