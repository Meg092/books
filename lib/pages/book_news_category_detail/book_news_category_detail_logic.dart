import 'package:get/get.dart';
import 'package:book_news/db_book_news/db_book_news.dart';
import 'package:book_news/db_book_news/book_news_entity.dart';

class BookNewsCategoryDetailLogic extends GetxController {
  final DB _db = Get.find<DB>();

  final selectedCategoryIndex = 0.obs;
  final categories = <CategoryEntity>[].obs;
  final images = <ImageEntity>[].obs;
  final isLoading = true.obs;

  String? initialCategory;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args != null && args['category'] != null) {
      initialCategory = args['category'] as String;
    }
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    try {
      isLoading.value = true;
      final categoriesList = await _db.getCategoriesByModuleName('recommend');
      categories.value = categoriesList;

      if (initialCategory != null) {
        final index = categories.indexWhere(
          (cat) => cat.name == initialCategory,
        );
        if (index != -1) {
          selectedCategoryIndex.value = index;
        }
      }

      if (categories.isNotEmpty) {
        await _loadImages(categories[selectedCategoryIndex.value].id!);
      }
    } catch (e) {
      print('Error loading categories: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _loadImages(int categoryId) async {
    try {
      isLoading.value = true;
      final imagesList = await _db.getImagesByCategoryId(categoryId);
      images.value = imagesList;
    } catch (e) {
      print('Error loading images: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void onCategoryTap(int index) {
    if (selectedCategoryIndex.value == index) return;
    selectedCategoryIndex.value = index;
    if (categories.isNotEmpty) {
      _loadImages(categories[index].id!);
    }
  }

  void onTemplateTap(ImageEntity image) {
    final currentCategory = categories[selectedCategoryIndex.value];
    final isBlackboard = currentCategory.name.toLowerCase() == 'blackboard';
    Get.toNamed(
      '/book_news_image_editor',
      arguments: {'image': image, 'isReadOnly': isBlackboard},
    );
  }
}
