import 'package:flutter_task_heba_khalifa/fetatures/home/data/model/product_model.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class AppDatabase {
  static Database? _database;

  static Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  static Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'products.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE products(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            imageUrl TEXT,
            currentPrice REAL,
            oldPrice REAL,
            soldCount INTEGER
          )
        ''');

        await _insertSeedData(db);
      },
    );
  }

  static Future<void> _insertSeedData(Database db) async {
    final seedProducts = [
      ProductModel(
        title: 'جاكيت شتوي أنيق',
        imageUrl: 'assets/images/Picture (4).png',
        currentPrice: "450",
        oldPrice: "600",
        soldCount: "1200",
      ),
      ProductModel(
        title: 'هودي كاجوال رجالي',
        imageUrl: 'assets/images/Picture (5).png',
        currentPrice: "320",
        oldPrice: "500",
        soldCount: "2500",
      ),
      ProductModel(
        title: 'حذاء رياضي مريح',
        imageUrl: 'assets/images/Picture (6).png',
        currentPrice: "600",
        oldPrice: "800",
        soldCount: "3300",
      ),
      ProductModel(
        title: 'تيشيرت كاجوال صيفي',
        imageUrl: 'assets/images/Picture (5).png',
        currentPrice: "250",
        oldPrice: "400",
        soldCount: "900",
      ),
    ];

    for (var product in seedProducts) {
      await db.insert('products', product.toMap());
    }
  }

  static Future<void> insertProduct(ProductModel product) async {
    final db = await database;
    await db.insert('products', product.toMap());
  }

  static Future<List<ProductModel>> getProducts() async {
    final db = await database;
    final result = await db.query('products');
    return result.map((e) => ProductModel.fromMap(e)).toList();
  }

  static Future<void> clearProducts() async {
    final db = await database;
    await db.delete('products');
  }
}
