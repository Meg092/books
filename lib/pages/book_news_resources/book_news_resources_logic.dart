import 'package:book_news/db_book_news/book_news_entity.dart';
import 'package:book_news/db_book_news/db_book_news.dart';
import 'package:get/get.dart';

class BookNewsResourcesLogic extends GetxController {
  late final DB _db;

  final selectedCategory = 0.obs;
  final categories = <CategoryEntity>[].obs;
  final images = <ImageEntity>[].obs;
  final isLoadingCategories = false.obs;
  final isLoadingImages = false.obs;
  final hasError = false.obs;

  @override
  void onInit() {
    super.onInit();
    _db = Get.find<DB>();
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    try {
      isLoadingCategories.value = true;
      hasError.value = false;

      final categoryList = await _db.getCategoriesByModuleName('resources');
      categories.value = categoryList;

      if (categoryList.isNotEmpty) {
        await _loadImages(categoryList[0].id!);
      }
    } catch (e) {
      hasError.value = true;
      print('Error loading categories: $e');
    } finally {
      isLoadingCategories.value = false;
    }
  }

  Future<void> _loadImages(int categoryId) async {
    try {
      isLoadingImages.value = true;

      final imageList = await _db.getImagesByCategoryId(categoryId);
      images.value = imageList;
    } catch (e) {
      print('Error loading images: $e');
    } finally {
      isLoadingImages.value = false;
    }
  }

  void onCategoryTap(int index) {
    if (index < 0 || index >= categories.length) return;

    selectedCategory.value = index;
    final categoryId = categories[index].id;
    if (categoryId != null) {
      _loadImages(categoryId);
    }
  }

  void onTemplateTap(ImageEntity image) {}
}
