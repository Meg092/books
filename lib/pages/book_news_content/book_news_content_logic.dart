import 'package:book_news/db_book_news/book_news_entity.dart';
import 'package:book_news/db_book_news/db_book_news.dart';
import 'package:get/get.dart';

class BookNewsContentLogic extends GetxController {
  final DB _db = Get.find<DB>();

  final selectedCategory = 0.obs;
  final categories = <CategoryEntity>[].obs;
  final articles = <ArticleEntity>[].obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    try {
      isLoading.value = true;
      final contentCategories = await _db.getCategoriesByModuleName('content');
      categories.value = contentCategories;

      if (contentCategories.isNotEmpty) {
        await _loadArticles(contentCategories.first.id!);
      }
    } catch (e) {
      print('Error loading categories: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _loadArticles(int categoryId) async {
    try {
      isLoading.value = true;
      final categoryArticles = await _db.getArticlesByCategoryId(categoryId);
      articles.value = categoryArticles;
    } catch (e) {
      print('Error loading articles: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void onCategoryTap(int index) {
    selectedCategory.value = index;
    if (categories.isNotEmpty && categories[index].id != null) {
      _loadArticles(categories[index].id!);
    }
  }

  void onArticleTap(int articleId) {
    print('Navigate to article detail: $articleId');
  }
}
