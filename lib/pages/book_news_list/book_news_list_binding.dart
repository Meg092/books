import 'package:get/get.dart';

import 'book_news_list_logic.dart';

class BookNewsListBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(
      BookNewsListLogic(),
      permanent: true,
    );
  }
}
