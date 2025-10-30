class CategoryEntity {
  final int? id;
  final String moduleName;
  final String name;
  final String? createdAt;

  const CategoryEntity({
    this.id,
    required this.moduleName,
    required this.name,
    this.createdAt,
  });

  factory CategoryEntity.fromMap(Map<String, dynamic> map) {
    return CategoryEntity(
      id: map['id'] as int?,
      moduleName: map['module_name'] as String,
      name: map['name'] as String,
      createdAt: map['created_at'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'module_name': moduleName,
      'name': name,
      'created_at': createdAt ?? DateTime.now().toIso8601String(),
    };
  }
}

class ImageEntity {
  final int? id;
  final String title;
  final String imagePath;
  final int categoryId;
  final String? createdAt;

  const ImageEntity({
    this.id,
    required this.title,
    required this.imagePath,
    required this.categoryId,
    this.createdAt,
  });

  factory ImageEntity.fromMap(Map<String, dynamic> map) {
    return ImageEntity(
      id: map['id'] as int?,
      title: map['title'] as String,
      imagePath: map['image_path'] as String,
      categoryId: map['category_id'] as int,
      createdAt: map['created_at'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'title': title,
      'image_path': imagePath,
      'category_id': categoryId,
      'created_at': createdAt ?? DateTime.now().toIso8601String(),
    };
  }
}

class ArticleEntity {
  final int? id;
  final String title;
  final String content;
  final int categoryId;
  final String? createdAt;

  const ArticleEntity({
    this.id,
    required this.title,
    required this.content,
    required this.categoryId,
    this.createdAt,
  });

  factory ArticleEntity.fromMap(Map<String, dynamic> map) {
    return ArticleEntity(
      id: map['id'] as int?,
      title: map['title'] as String,
      content: map['content'] as String,
      categoryId: map['category_id'] as int,
      createdAt: map['created_at'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'title': title,
      'content': content,
      'category_id': categoryId,
      'created_at': createdAt ?? DateTime.now().toIso8601String(),
    };
  }
}
