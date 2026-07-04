import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

/// Single sqflite helper for the whole app (same idea as the Dealer app's
/// DBNotificationHelper, extended to all Mess Management tables).
///
/// Tables:
///   members  — the people in the mess (incl. their login email & role)
///   meals    — per-member, per-date breakfast/lunch/dinner counts
///   bazar    — expense / shopping entries (who bought, amount, date)
///   deposits — money a member pays into the mess fund
class MessDBHelper {
  static final MessDBHelper _instance = MessDBHelper._internal();
  factory MessDBHelper() => _instance;
  MessDBHelper._internal();

  static Database? _db;

  Future<Database> get database async {
    _db ??= await _initDB();
    return _db!;
  }

  Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, "mess_management.db");
    return await openDatabase(
      path,
      version: 2,
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          // userId column added in v2 (login is by User ID).
          await db.execute("ALTER TABLE members ADD COLUMN userId TEXT");
        }
      },
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE members (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            userId TEXT,
            email TEXT,
            phone TEXT,
            password TEXT,
            role TEXT DEFAULT 'member',
            photoUrl TEXT,
            joinDate TEXT
          )
        ''');
        await db.execute('''
          CREATE TABLE meals (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            memberId INTEGER NOT NULL,
            date TEXT NOT NULL,
            breakfast REAL DEFAULT 0,
            lunch REAL DEFAULT 0,
            dinner REAL DEFAULT 0
          )
        ''');
        await db.execute('''
          CREATE TABLE bazar (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            memberId INTEGER,
            buyerName TEXT,
            amount REAL NOT NULL,
            date TEXT NOT NULL,
            note TEXT
          )
        ''');
        await db.execute('''
          CREATE TABLE deposits (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            memberId INTEGER NOT NULL,
            amount REAL NOT NULL,
            date TEXT NOT NULL,
            note TEXT
          )
        ''');
      },
    );
  }

  // ----------------------------- Generic CRUD -----------------------------
  Future<int> insert(String table, Map<String, dynamic> data) async {
    final db = await database;
    return db.insert(table, data);
  }

  Future<int> update(String table, int id, Map<String, dynamic> data) async {
    final db = await database;
    return db.update(table, data, where: "id = ?", whereArgs: [id]);
  }

  Future<int> delete(String table, int id) async {
    final db = await database;
    return db.delete(table, where: "id = ?", whereArgs: [id]);
  }

  Future<List<Map<String, dynamic>>> getAll(String table, {String? orderBy}) async {
    final db = await database;
    return db.query(table, orderBy: orderBy ?? "id DESC");
  }

  Future<List<Map<String, dynamic>>> query(
    String table, {
    String? where,
    List<Object?>? whereArgs,
    String? orderBy,
  }) async {
    final db = await database;
    return db.query(table, where: where, whereArgs: whereArgs, orderBy: orderBy);
  }

  // ----------------------------- Aggregates -----------------------------
  Future<double> sumColumn(String table, String column, {String? where, List<Object?>? whereArgs}) async {
    final db = await database;
    final result = await db.rawQuery(
      "SELECT IFNULL(SUM($column),0) AS total FROM $table${where != null ? ' WHERE $where' : ''}",
      whereArgs,
    );
    return (result.first["total"] as num?)?.toDouble() ?? 0.0;
  }

  Future<int> count(String table, {String? where, List<Object?>? whereArgs}) async {
    final db = await database;
    final result = await db.rawQuery(
      "SELECT COUNT(*) AS c FROM $table${where != null ? ' WHERE $where' : ''}",
      whereArgs,
    );
    return (result.first["c"] as int?) ?? 0;
  }

  /// Total meal units (breakfast+lunch+dinner) optionally filtered by member/date.
  Future<double> totalMeals({int? memberId, String? date}) async {
    final db = await database;
    final clauses = <String>[];
    final args = <Object?>[];
    if (memberId != null) {
      clauses.add("memberId = ?");
      args.add(memberId);
    }
    if (date != null) {
      clauses.add("date = ?");
      args.add(date);
    }
    final where = clauses.isEmpty ? "" : " WHERE ${clauses.join(' AND ')}";
    final result = await db.rawQuery(
      "SELECT IFNULL(SUM(breakfast + lunch + dinner),0) AS total FROM meals$where",
      args,
    );
    return (result.first["total"] as num?)?.toDouble() ?? 0.0;
  }

  /// Wipes meals / bazar / deposits (used by "Reset month data" in Settings).
  /// Members are kept.
  Future<void> resetMonthData() async {
    final db = await database;
    await db.delete("meals");
    await db.delete("bazar");
    await db.delete("deposits");
  }
}
