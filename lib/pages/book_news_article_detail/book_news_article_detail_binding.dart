import 'package:get/get.dart';
import 'package:book_news/pages/book_news_article_detail/book_news_article_detail_logic.dart';

class BookNewsArticleDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BookNewsArticleDetailLogic());
  }
}
