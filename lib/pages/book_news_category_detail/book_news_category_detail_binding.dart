import 'package:get/get.dart';
import 'package:book_news/pages/book_news_category_detail/book_news_category_detail_logic.dart';

class BookNewsCategoryDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BookNewsCategoryDetailLogic());
  }
}
