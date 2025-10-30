import 'package:get/get.dart';

class BookNewsArticleDetailLogic extends GetxController {
  final articleTitle = ''.obs;
  final articleContent = ''.obs;
  final articleImage = ''.obs;

  final Map<String, String> _titleToKeyMap = {
    'Drowning Safety': 'drowning',
    'Teachers Day': 'teacher_day',
    'Summer Vacation': 'summer_vacation',
    'Book News': 'book_news',
  };

  @override
  void onInit() {
    super.onInit();
    final String topicId = Get.arguments?['topicId'] ?? '';

    final String dataKey = _titleToKeyMap[topicId] ?? '';

    if (dataKey.isNotEmpty && data.containsKey(dataKey)) {
      final articleData = data[dataKey]!;
      articleTitle.value = topicId;
      articleImage.value = articleData['image'] ?? '';
      articleContent.value = articleData['content'] ?? '';
    } else {
      articleTitle.value = topicId;
      articleImage.value = '';
      articleContent.value = 'Content not found.';
    }
  }
}

const data = {
  'drowning': {
    'image': 'assets/drowning.jpg',
    'content':
        'Drowning is a silent killer, claiming over 236,000 lives worldwide each year. It strikes in seconds—often without warning cries for help. Children under 5 and males are at highest risk, with 90% of cases occurring in low- and middle-income countries.',
  },
  'teacher_day': {
    'image': 'assets/teacher_day.jpg',
    'content':
        'Teacher\'s Day, celebrated globally on October 5th (or varying dates by country), honors the dedication of educators who shape our future. In 2025, we recognize their tireless efforts in fostering knowledge, resilience, and creativity, especially after challenging times. Teachers inspire over 1.5 billion students worldwide, adapting to new technologies and diverse learning needs.',
  },
  'summer_vacation': {
    'image': 'assets/summer.jpg',
    'content':
        'Summer vacation is here, and the students happily went home. This is because the intense study has ended. I am also happy to go home, but I have to take some time to preview the eighth grade math subjects during the vacation, so when others are playing, I am studying, and when others are studying, I am also studying. As the saying goes, "The early bird catches the worm".',
  },
  'book_news': {
    'image': 'assets/book_news.jpg',
    'content':
        'BookReading opens doors to new worlds, and in 2025, with over 2.2 billion books sold annually, it remains a global passion. Celebrated on World Book Day (April 23rd), this habit boosts brainpower—studies show readers improve focus by 25% and vocabulary by 15%. On October 25, 2025, at 6:04 PM JST in Japan, let\'s dive into the joy of stories.',
  },
};
