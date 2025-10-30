import 'package:get/get.dart';
import 'package:book_news/pages/book_news_settings/book_news_settings_logic.dart';

class BookNewsSettingsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BookNewsSettingsLogic());
  }
}
