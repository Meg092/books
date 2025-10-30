import 'package:get/get.dart';
import 'book_news_image_editor_logic.dart';

class BookNewsImageEditorBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BookNewsImageEditorLogic());
  }
}
