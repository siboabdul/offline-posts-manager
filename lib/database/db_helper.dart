import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  static Database? _database;

  static Future<Database> getDatabase() async {
    if (_database != null) return _database!;

    try {
      String path = join(await getDatabasesPath(), 'posts.db');

      _database = await openDatabase(
        path,
        version: 1,
        onCreate: (db, version) async {
          await db.execute('''
            CREATE TABLE posts(
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              title TEXT NOT NULL,
              content TEXT NOT NULL
            )
          ''');
        },
      );

      return _database!;
    } catch (e) {
      throw Exception('Database initialization failed: ${e.toString()}');
    }
  }

  // CREATE - Insert post
  static Future<int> insertPost(Map<String, dynamic> post) async {
    try {
      final db = await getDatabase();
      return await db.insert('posts', post);
    } catch (e) {
      throw Exception('Failed to insert post: ${e.toString()}');
    }
  }

  // READ - Get all posts
  static Future<List<Map<String, dynamic>>> getPosts() async {
    try {
      final db = await getDatabase();
      return await db.query('posts', orderBy: 'id DESC');
    } catch (e) {
      throw Exception('Failed to fetch posts: ${e.toString()}');
    }
  }

  // UPDATE - Update post
  static Future<int> updatePost(int id, Map<String, dynamic> post) async {
    try {
      final db = await getDatabase();
      return await db.update('posts', post, where: 'id = ?', whereArgs: [id]);
    } catch (e) {
      throw Exception('Failed to update post: ${e.toString()}');
    }
  }

  // DELETE - Delete post
  static Future<int> deletePost(int id) async {
    try {
      final db = await getDatabase();
      return await db.delete('posts', where: 'id = ?', whereArgs: [id]);
    } catch (e) {
      throw Exception('Failed to delete post: ${e.toString()}');
    }
  }
}
