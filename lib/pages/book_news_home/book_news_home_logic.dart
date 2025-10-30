import 'package:get/get.dart';

class BookNewsHomeLogic extends GetxController {
  void onCategoryTap(String category) {
    Get.toNamed(
      '/book_news_category_detail',
      arguments: {'category': category},
    );
  }

  void onTopicTap(String topicId) {
    Get.toNamed('/book_news_article_detail', arguments: {'topicId': topicId});
  }
}
