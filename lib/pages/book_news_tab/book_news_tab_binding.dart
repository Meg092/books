import 'package:get/get.dart';
import 'package:book_news/pages/book_news_tab/book_news_tab_logic.dart';
import 'package:book_news/pages/book_news_home/book_news_home_logic.dart';
import 'package:book_news/pages/book_news_resources/book_news_resources_logic.dart';
import 'package:book_news/pages/book_news_content/book_news_content_logic.dart';
import 'package:book_news/pages/book_news_settings/book_news_settings_logic.dart';

class BookNewsTabBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BookNewsTabLogic());
    Get.lazyPut(() => BookNewsHomeLogic());
    Get.lazyPut(() => BookNewsResourcesLogic());
    Get.lazyPut(() => BookNewsContentLogic());
    Get.lazyPut(() => BookNewsSettingsLogic());
  }
}
