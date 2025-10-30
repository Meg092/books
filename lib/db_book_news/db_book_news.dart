import 'package:book_news/db_book_news/book_news_entity.dart';
import 'package:book_news/db_book_news/data.dart';
import 'package:get/get.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DB extends GetxService {
  late Database database;

  Future<DB> init() async {
    String databasesPath = await getDatabasesPath();
    String path = join(databasesPath, 'book_news.db');

    database = await openDatabase(path, version: 1, onCreate: _onCreate);

    return this;
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE category (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        module_name TEXT NOT NULL,
        name TEXT NOT NULL,
        created_at TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE image (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        image_path TEXT NOT NULL,
        category_id INTEGER NOT NULL,
        created_at TEXT NOT NULL,
        FOREIGN KEY (category_id) REFERENCES category (id)
      )
    ''');

    await db.execute('''
      CREATE TABLE article (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        content TEXT NOT NULL,
        category_id INTEGER NOT NULL,
        created_at TEXT NOT NULL,
        FOREIGN KEY (category_id) REFERENCES category (id)
      )
    ''');

    await ResourcesData.initializeResourcesData(db);

    await ContentData.initializeContentData(db);

    await ArticleData.initializeArticleData(db);
  }

  Future<List<CategoryEntity>> getCategories() async {
    try {
      final List<Map<String, dynamic>> maps = await database.query(
        'category',
        orderBy: 'created_at DESC, id DESC',
      );
      return maps.map((map) => CategoryEntity.fromMap(map)).toList();
    } catch (e) {
      print('Error getting categories: $e');
      return [];
    }
  }

  Future<List<CategoryEntity>> getCategoriesByModuleName(
    String moduleName,
  ) async {
    try {
      final List<Map<String, dynamic>> maps = await database.query(
        'category',
        where: 'module_name = ?',
        whereArgs: [moduleName],
        orderBy: 'created_at DESC, id DESC',
      );
      return maps.map((map) => CategoryEntity.fromMap(map)).toList();
    } catch (e) {
      print('Error getting categories by module name: $e');
      return [];
    }
  }

  Future<List<String>> getModuleNames() async {
    try {
      final List<Map<String, dynamic>> maps = await database.rawQuery(
        'SELECT DISTINCT module_name FROM category ORDER BY module_name',
      );
      return maps.map((map) => map['module_name'] as String).toList();
    } catch (e) {
      print('Error getting module names: $e');
      return [];
    }
  }

  Future<CategoryEntity?> getCategoryById(int id) async {
    try {
      final List<Map<String, dynamic>> maps = await database.query(
        'category',
        where: 'id = ?',
        whereArgs: [id],
      );
      if (maps.isNotEmpty) {
        return CategoryEntity.fromMap(maps.first);
      }
      return null;
    } catch (e) {
      print('Error getting category by id: $e');
      return null;
    }
  }

  Future<int> insertCategory(CategoryEntity category) async {
    try {
      return await database.insert('category', category.toMap());
    } catch (e) {
      print('Error inserting category: $e');
      return -1;
    }
  }

  Future<int> updateCategory(CategoryEntity category) async {
    try {
      return await database.update(
        'category',
        category.toMap(),
        where: 'id = ?',
        whereArgs: [category.id],
      );
    } catch (e) {
      print('Error updating category: $e');
      return 0;
    }
  }

  Future<int> deleteCategory(int id) async {
    try {
      return await database.delete(
        'category',
        where: 'id = ?',
        whereArgs: [id],
      );
    } catch (e) {
      print('Error deleting category: $e');
      return 0;
    }
  }

  Future<List<ImageEntity>> getImages() async {
    try {
      final List<Map<String, dynamic>> maps = await database.query(
        'image',
        orderBy: 'created_at DESC, id DESC',
      );
      return maps.map((map) => ImageEntity.fromMap(map)).toList();
    } catch (e) {
      print('Error getting images: $e');
      return [];
    }
  }

  Future<ImageEntity?> getImageById(int id) async {
    try {
      final List<Map<String, dynamic>> maps = await database.query(
        'image',
        where: 'id = ?',
        whereArgs: [id],
      );
      if (maps.isNotEmpty) {
        return ImageEntity.fromMap(maps.first);
      }
      return null;
    } catch (e) {
      print('Error getting image by id: $e');
      return null;
    }
  }

  Future<List<ImageEntity>> getImagesByCategoryId(int categoryId) async {
    try {
      final List<Map<String, dynamic>> maps = await database.query(
        'image',
        where: 'category_id = ?',
        whereArgs: [categoryId],
        orderBy: 'created_at ASC, id ASC',
      );
      return maps.map((map) => ImageEntity.fromMap(map)).toList();
    } catch (e) {
      print('Error getting images by category id: $e');
      return [];
    }
  }

  Future<int> insertImage(ImageEntity image) async {
    try {
      return await database.insert('image', image.toMap());
    } catch (e) {
      print('Error inserting image: $e');
      return -1;
    }
  }

  Future<int> updateImage(ImageEntity image) async {
    try {
      return await database.update(
        'image',
        image.toMap(),
        where: 'id = ?',
        whereArgs: [image.id],
      );
    } catch (e) {
      print('Error updating image: $e');
      return 0;
    }
  }

  Future<int> deleteImage(int id) async {
    try {
      return await database.delete('image', where: 'id = ?', whereArgs: [id]);
    } catch (e) {
      print('Error deleting image: $e');
      return 0;
    }
  }

  Future<List<ArticleEntity>> getArticles() async {
    try {
      final List<Map<String, dynamic>> maps = await database.query(
        'article',
        orderBy: 'created_at DESC, id DESC',
      );
      return maps.map((map) => ArticleEntity.fromMap(map)).toList();
    } catch (e) {
      print('Error getting articles: $e');
      return [];
    }
  }

  Future<ArticleEntity?> getArticleById(int id) async {
    try {
      final List<Map<String, dynamic>> maps = await database.query(
        'article',
        where: 'id = ?',
        whereArgs: [id],
      );
      if (maps.isNotEmpty) {
        return ArticleEntity.fromMap(maps.first);
      }
      return null;
    } catch (e) {
      print('Error getting article by id: $e');
      return null;
    }
  }

  Future<List<ArticleEntity>> getArticlesByCategoryId(int categoryId) async {
    try {
      final List<Map<String, dynamic>> maps = await database.query(
        'article',
        where: 'category_id = ?',
        whereArgs: [categoryId],
        orderBy: 'created_at DESC, id DESC',
      );
      return maps.map((map) => ArticleEntity.fromMap(map)).toList();
    } catch (e) {
      print('Error getting articles by category id: $e');
      return [];
    }
  }

  Future<int> insertArticle(ArticleEntity article) async {
    try {
      return await database.insert('article', article.toMap());
    } catch (e) {
      print('Error inserting article: $e');
      return -1;
    }
  }

  Future<int> updateArticle(ArticleEntity article) async {
    try {
      return await database.update(
        'article',
        article.toMap(),
        where: 'id = ?',
        whereArgs: [article.id],
      );
    } catch (e) {
      print('Error updating article: $e');
      return 0;
    }
  }

  Future<int> deleteArticle(int id) async {
    try {
      return await database.delete('article', where: 'id = ?', whereArgs: [id]);
    } catch (e) {
      print('Error deleting article: $e');
      return 0;
    }
  }
}
