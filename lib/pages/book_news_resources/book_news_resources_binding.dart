import 'package:get/get.dart';
import 'package:book_news/pages/book_news_resources/book_news_resources_logic.dart';

class BookNewsResourcesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BookNewsResourcesLogic());
  }
}


