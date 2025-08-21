import 'dart:async';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/customer.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  factory DatabaseHelper() => _instance;

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    try {
      // Get database path
      String databasesPath = await getDatabasesPath();
      String path = join(databasesPath, 'customer_database.db');
      
      print('Initializing database at: $path'); // Debug log
      
      // Open database with proper error handling
      Database db = await openDatabase(
        path,
        version: 1,
        onCreate: _onCreate,
        onOpen: (database) {
          print('Database opened successfully');
        },
      );
      
      return db;
    } catch (e) {
      print('Error initializing database: $e');
      rethrow;
    }
  }

  Future<void> _onCreate(Database db, int version) async {
    try {
      print('Creating database table...');
      await db.execute('''
        CREATE TABLE customers(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          fullName TEXT NOT NULL,
          mobileNo TEXT NOT NULL,
          email TEXT NOT NULL,
          address TEXT NOT NULL,
          latitude REAL NOT NULL,
          longitude REAL NOT NULL,
          geoAddress TEXT NOT NULL,
          imagePath TEXT,
          createdAt TEXT NOT NULL
        )
      ''');
      print('Database table created successfully');
    } catch (e) {
      print('Error creating database table: $e');
      rethrow;
    }
  }

  Future<int> insertCustomer(Customer customer) async {
    try {
      final db = await database;
      int result = await db.insert('customers', customer.toMap());
      print('Customer inserted with ID: $result');
      return result;
    } catch (e) {
      print('Error inserting customer: $e');
      rethrow;
    }
  }

  Future<List<Customer>> getAllCustomers() async {
    try {
      final db = await database;
      final List<Map<String, dynamic>> maps = await db.query(
        'customers', 
        orderBy: 'createdAt DESC'
      );
      
      print('Retrieved ${maps.length} customers from database');
      
      return List.generate(maps.length, (i) {
        return Customer.fromMap(maps[i]);
      });
    } catch (e) {
      print('Error getting all customers: $e');
      rethrow;
    }
  }

  Future<Customer?> getCustomer(int id) async {
    try {
      final db = await database;
      final List<Map<String, dynamic>> maps = await db.query(
        'customers',
        where: 'id = ?',
        whereArgs: [id],
      );

      if (maps.isNotEmpty) {
        return Customer.fromMap(maps.first);
      }
      return null;
    } catch (e) {
      print('Error getting customer with id $id: $e');
      return null;
    }
  }

  Future<int> updateCustomer(Customer customer) async {
    try {
      final db = await database;
      int result = await db.update(
        'customers',
        customer.toMap(),
        where: 'id = ?',
        whereArgs: [customer.id],
      );
      print('Customer updated: $result rows affected');
      return result;
    } catch (e) {
      print('Error updating customer: $e');
      rethrow;
    }
  }

  Future<int> deleteCustomer(int id) async {
    try {
      final db = await database;
      int result = await db.delete(
        'customers',
        where: 'id = ?',
        whereArgs: [id],
      );
      print('Customer deleted: $result rows affected');
      return result;
    } catch (e) {
      print('Error deleting customer: $e');
      rethrow;
    }
  }

  // Test database connectivity
  Future<bool> testConnection() async {
    try {
      final db = await database;
      await db.rawQuery('SELECT 1');
      print('Database connection test: SUCCESS');
      return true;
    } catch (e) {
      print('Database connection test: FAILED - $e');
      return false;
    }
  }

  // Get database info
  Future<void> getDatabaseInfo() async {
    try {
      final db = await database;
      final version = await db.getVersion();
      final path = db.path;
      print('Database Info - Path: $path, Version: $version');
    } catch (e) {
      print('Error getting database info: $e');
    }
  }

  Future<void> close() async {
    try {
      if (_database != null) {
        await _database!.close();
        _database = null;
        print('Database closed successfully');
      }
    } catch (e) {
      print('Error closing database: $e');
    }
  }
}