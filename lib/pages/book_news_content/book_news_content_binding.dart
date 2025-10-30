import 'package:get/get.dart';
import 'package:book_news/pages/book_news_content/book_news_content_logic.dart';

class BookNewsContentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BookNewsContentLogic());
  }
}
