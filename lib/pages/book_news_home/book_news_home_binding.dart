import 'package:get/get.dart';
import 'package:book_news/pages/book_news_home/book_news_home_logic.dart';

class BookNewsHomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BookNewsHomeLogic());
  }
}

