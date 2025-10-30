import 'package:sqflite/sqflite.dart';

class ResourcesData {
  static const Map<String, String> categoryMappings = {
    'black_board': 'Blackboard',
    'drowning': 'Drowning Prevention',
    'fire_safety': 'Fire Safety',
    'font_header': 'Font Header',
    'handbook': 'Handbook Layout',
    'mother_day': "Mother's Day",
    'study': 'Study News',
    'traffic_safety': 'Traffic Safety',
  };

  static const Map<String, List<String>> imageFileMappings = {
    'black_board': [
      'blackboard_01.webp',
      'blackboard_02.webp',
      'blackboard_03.webp',
      'blackboard_04.webp',
      'blackboard_05.webp',
      'blackboard_06.webp',
      'blackboard_07.webp',
      'blackboard_08.webp',
      'blackboard_09.webp',
      'blackboard_10.webp',
      'blackboard_11.webp',
      'blackboard_12.webp',
      'blackboard_13.webp',
    ],
    'drowning': [
      'drowning_01.jpg',
      'drowning_02.jpg',
      'drowning_03.webp',
      'drowning_04.webp',
      'drowning_05.webp',
      'drowning_06.webp',
      'drowning_07.jpeg',
      'drowning_08.jpeg',
      'drowning_09.jpg',
    ],
    'fire_safety': [
      'fire_safety_01.jpg',
      'fire_safety_02.jpg',
      'fire_safety_03.webp',
      'fire_safety_04.webp',
      'fire_safety_05.webp',
      'fire_safety_06.webp',
      'fire_safety_07.webp',
      'fire_safety_08.webp',
      'fire_safety_09.webp',
    ],
    'font_header': [
      'font_header_01.jpeg',
      'font_header_02.jpeg',
      'font_header_03.jpeg',
      'font_header_04.jpeg',
      'font_header_05.jpeg',
      'font_header_06.jpeg',
    ],
    'handbook': [
      'handbook_01.png',
      'handbook_02.png',
      'handbook_03.png',
      'handbook_04.png',
      'handbook_05.png',
      'handbook_06.png',
    ],
    'mother_day': [
      'mothers_day_01.webp',
      'mothers_day_02.webp',
      'mothers_day_03.webp',
      'mothers_day_04.webp',
      'mothers_day_05.webp',
      'mothers_day_06.webp',
      'mothers_day_07.webp',
      'mothers_day_08.webp',
      'mothers_day_09.webp',
      'mothers_day_10.webp',
      'mothers_day_11.webp',
      'mothers_day_12.webp',
      'mothers_day_13.webp',
      'mothers_day_14.webp',
      'mothers_day_15.webp',
      'mothers_day_16.webp',
    ],
    'study': [
      'study_01.webp',
      'study_02.webp',
      'study_03.webp',
      'study_04.webp',
      'study_05.webp',
      'study_06.webp',
      'study_07.webp',
      'study_08.webp',
      'study_09.webp',
      'study_10.webp',
      'study_11.webp',
      'study_12.webp',
    ],
    'traffic_safety': [
      'traffic_safety_01.webp',
      'traffic_safety_02.webp',
      'traffic_safety_03.webp',
      'traffic_safety_04.webp',
      'traffic_safety_05.webp',
      'traffic_safety_06.webp',
      'traffic_safety_07.webp',
      'traffic_safety_08.webp',
      'traffic_safety_09.webp',
      'traffic_safety_10.webp',
      'traffic_safety_11.webp',
    ],
  };

  static Future<void> initializeResourcesData(Database db) async {
    try {
      const recommendCategories = ['font_header', 'handbook', 'black_board'];

      for (final entry in categoryMappings.entries) {
        final directoryName = entry.key;
        final categoryName = entry.value;

        final moduleName =
            recommendCategories.contains(directoryName)
                ? 'recommend'
                : 'resources';

        final categoryId = await db.insert('category', {
          'module_name': moduleName,
          'name': categoryName,
          'created_at': DateTime.now().toIso8601String(),
        });

        final imageFiles = imageFileMappings[directoryName];
        if (imageFiles == null || imageFiles.isEmpty) continue;

        for (int i = 0; i < imageFiles.length; i++) {
          final fileName = imageFiles[i];
          final imageNumber = i + 1;
          final imageTitle = '$categoryName $imageNumber';
          final imagePath = 'assets/resources/$directoryName/$fileName';

          await db.insert('image', {
            'title': imageTitle,
            'image_path': imagePath,
            'category_id': categoryId,
            'created_at': DateTime.now().toIso8601String(),
          });
        }
      }

      print(
        'Resources data initialized successfully: ${categoryMappings.length} categories, ${imageFileMappings.values.fold<int>(0, (sum, list) => sum + list.length)} images',
      );
    } catch (e) {
      print('Error initializing resources data: $e');
      rethrow;
    }
  }
}

class ContentData {
  static const List<Map<String, String>> contentCategories = [
    {
      'name': 'Summer/Winter Vacation',
      'description': 'Educational content for summer and winter holidays',
    },
    {
      'name': 'Spring Festival Safety',
      'description':
          'Safety tips and guidelines for Spring Festival celebrations',
    },
    {
      'name': 'Book News',
      'description': 'Latest news and updates from the world of books',
    },
    {
      'name': 'Dragon Boat Festival',
      'description':
          'Cultural traditions and celebrations of Dragon Boat Festival',
    },
    {
      'name': "Children's Day",
      'description': 'Special content and activities for Children\'s Day',
    },
    {
      'name': 'Drowning Prevention',
      'description': 'Water safety education and drowning prevention tips',
    },
    {
      'name': 'National Security',
      'description': 'National security awareness and education',
    },
    {
      'name': 'National Day',
      'description': 'National Day celebrations and patriotic education',
    },
    {
      'name': "Teacher's Day",
      'description': 'Honoring teachers and educational excellence',
    },
  ];

  static Future<void> initializeContentData(Database db) async {
    try {
      for (final category in contentCategories) {
        final categoryName = category['name']!;

        await db.insert('category', {
          'module_name': 'content',
          'name': categoryName,
          'created_at': DateTime.now().toIso8601String(),
        });
      }

      print(
        'Content data initialized successfully: ${contentCategories.length} categories',
      );
    } catch (e) {
      print('Error initializing content data: $e');
      rethrow;
    }
  }
}

class ArticleData {
  static Future<void> initializeArticleData(Database db) async {
    try {
      final List<Map<String, dynamic>> categories = await db.query(
        'category',
        where: 'module_name = ?',
        whereArgs: ['content'],
      );

      for (final category in categories) {
        final categoryId = category['id'] as int;
        final categoryName = category['name'] as String;

        final articles = _getArticlesForCategory(categoryName);

        for (final article in articles) {
          await db.insert('article', {
            'title': article['title'],
            'content': article['content'],
            'category_id': categoryId,
            'created_at': DateTime.now().toIso8601String(),
          });
        }
      }

      print('Article data initialized successfully');
    } catch (e) {
      print('Error initializing article data: $e');
      rethrow;
    }
  }

  static List<Map<String, String>> _getArticlesForCategory(
    String categoryName,
  ) {
    switch (categoryName) {
      case 'Summer/Winter Vacation':
        return _summerWinterVacationArticles;
      case 'Spring Festival Safety':
        return _springFestivalSafetyArticles;
      case 'Book News':
        return _bookNewsArticles;
      case 'Dragon Boat Festival':
        return _dragonBoatFestivalArticles;
      case "Children's Day":
        return _childrensDayArticles;
      case 'Drowning Prevention':
        return _drowningPreventionArticles;
      case 'National Security':
        return _nationalSecurityArticles;
      case 'National Day':
        return _nationalDayArticles;
      case "Teacher's Day":
        return _teachersDayArticles;
      default:
        return [];
    }
  }

  static const List<Map<String, String>> _summerWinterVacationArticles = [
    {
      'title': 'How to Plan a Productive Summer Vacation',
      'content':
          'Summer vacation is a great time to relax and recharge, but it can also be an opportunity to learn new skills, pursue hobbies, and prepare for the upcoming school year. Start by setting clear goals for what you want to achieve during your break. Create a balanced schedule that includes time for study, recreation, and family activities.',
    },
    {
      'title': 'Top 10 Books to Read During Winter Break',
      'content':
          'Winter break is the perfect time to curl up with a good book. From classic literature to contemporary fiction, educational non-fiction to inspiring biographies, reading enriches your mind and expands your horizons. Make a reading list and challenge yourself to complete it before school starts again.',
    },
    {
      'title': 'Summer Safety Tips for Students',
      'content':
          'Safety should always be a priority during summer vacation. Whether you are swimming, cycling, or traveling, remember to follow safety guidelines. Always wear appropriate protective gear, stay hydrated in hot weather, apply sunscreen regularly, and never swim without adult supervision.',
    },
    {
      'title': 'Creative Winter Activities for Learning',
      'content':
          'Winter does not have to be boring. Engage in creative activities that combine fun with learning. Try science experiments with ice and snow, learn winter photography, practice creative writing about winter scenes, or explore indoor gardening. These activities keep your mind active while enjoying the season.',
    },
    {
      'title': 'Building Good Study Habits During Vacation',
      'content':
          'Vacation time should not mean completely abandoning your studies. Dedicate a small portion of each day to reviewing what you learned last semester and previewing upcoming topics. This prevents the summer learning loss and helps you start the new term with confidence.',
    },
    {
      'title': 'Family Bonding Activities for Holiday Season',
      'content':
          'Use vacation time to strengthen family connections. Plan activities everyone can enjoy together such as cooking traditional meals, playing board games, watching educational documentaries, or taking nature walks. These shared experiences create lasting memories.',
    },
    {
      'title': 'Volunteer Opportunities During School Break',
      'content':
          'Make a difference in your community by volunteering during vacation. Help at local libraries, community centers, or charity organizations. Volunteering teaches valuable life skills, builds character, and looks great on college applications.',
    },
    {
      'title': 'Setting Goals for the Next School Year',
      'content':
          'Use the vacation to reflect on the past year and set goals for the upcoming one. Think about what subjects need more attention, what extracurricular activities interest you, and what personal growth you want to achieve. Write down your goals and create an action plan.',
    },
    {
      'title': 'Healthy Eating Habits During Vacation',
      'content':
          'It is easy to develop unhealthy eating habits during vacation with irregular schedules and more snacking. Maintain a balanced diet with plenty of fruits, vegetables, and water. Limit sugary drinks and processed snacks to keep your energy levels stable.',
    },
    {
      'title': 'Staying Active and Fit During Holidays',
      'content':
          'Physical activity is important even during vacation. Engage in sports, go hiking, try yoga, or simply take daily walks. Regular exercise keeps you healthy, improves mood, and helps maintain a good sleep schedule.',
    },
  ];

  static const List<Map<String, String>> _springFestivalSafetyArticles = [
    {
      'title': 'Firework Safety During Spring Festival',
      'content':
          'Fireworks are a traditional part of Spring Festival celebrations, but they can be dangerous if not handled properly. Always follow local regulations, never let children handle fireworks unsupervised, maintain a safe distance, and have water or a fire extinguisher nearby.',
    },
    {
      'title': 'Fire Prevention Tips for the Holiday Season',
      'content':
          'During Spring Festival, homes use more electrical decorations and cooking equipment, increasing fire risks. Check electrical cords for damage, do not overload outlets, keep flammable materials away from heat sources, and ensure smoke detectors are working properly.',
    },
    {
      'title': 'Travel Safety During Spring Festival Rush',
      'content':
          'The Spring Festival travel period is the busiest time of year. Plan your journey in advance, arrive early at stations, keep valuables secure, stay aware of your surroundings, and have emergency contact numbers readily available.',
    },
    {
      'title': 'Food Safety at Festival Gatherings',
      'content':
          'Spring Festival involves many family feasts and gatherings. Practice food safety by ensuring proper food storage, cooking meat thoroughly, washing hands before handling food, and being cautious with leftovers. Food poisoning can ruin holiday celebrations.',
    },
    {
      'title': 'Preventing Accidents During Family Reunions',
      'content':
          'With large family gatherings, accidents can happen. Keep first aid supplies handy, supervise children around cooking areas and decorations, be careful with hot liquids, and ensure everyone knows emergency procedures.',
    },
    {
      'title': 'Cyber Safety During Holiday Shopping',
      'content':
          'Online shopping peaks during Spring Festival. Protect yourself by using secure websites, avoiding public Wi-Fi for transactions, creating strong passwords, and being wary of deals that seem too good to be true.',
    },
    {
      'title': 'Alcohol Safety and Responsible Celebration',
      'content':
          'Spring Festival celebrations often involve alcohol. Adults should drink responsibly, never drink and drive, and ensure that alcoholic beverages are kept away from children. Know your limits and have a safe way to get home.',
    },
    {
      'title': 'Protecting Your Home During Travel',
      'content':
          'If traveling during Spring Festival, secure your home properly. Lock all doors and windows, stop mail delivery, use timers for lights, and inform trusted neighbors of your absence. Consider installing security cameras.',
    },
    {
      'title': 'Health Precautions During Festival Season',
      'content':
          'Large gatherings can spread illness. Wash hands frequently, avoid close contact if you feel unwell, get adequate rest despite late celebrations, and maintain hygiene practices to protect yourself and others.',
    },
  ];

  static const List<Map<String, String>> _bookNewsArticles = [
    {
      'title': 'Benefits of Daily Reading for Students',
      'content':
          'Reading every day improves vocabulary, enhances concentration, reduces stress, and expands knowledge. Students who read regularly perform better academically across all subjects. Make reading a daily habit by setting aside at least 20 minutes each day.',
    },
    {
      'title': 'How to Choose Age-Appropriate Books',
      'content':
          'Selecting the right books is important for maintaining reading interest. Consider reading level, topic interest, book length, and content appropriateness. Visit your school or local library for recommendations from librarians who specialize in youth literature.',
    },
    {
      'title': 'Creating a Personal Reading Space',
      'content':
          'Having a dedicated reading space encourages the reading habit. Find a quiet, comfortable spot with good lighting. Keep your favorite books nearby, add comfortable seating, and minimize distractions to create an inviting reading environment.',
    },
    {
      'title': 'The Importance of Reading Diverse Genres',
      'content':
          'Do not limit yourself to one type of book. Explore fiction, non-fiction, poetry, biographies, science, and history. Different genres develop different skills and perspectives. Challenge yourself to read at least one book from a new genre each month.',
    },
    {
      'title': 'Building a Home Library Collection',
      'content':
          'Start building your own book collection with titles you love and want to revisit. Mix classic literature with contemporary works, include reference books, and organize them in a way that makes sense to you. A personal library is a treasure that grows with you.',
    },
    {
      'title': 'Book Clubs: Learning Through Discussion',
      'content':
          'Joining or starting a book club enhances reading comprehension through discussion. Sharing perspectives with others deepens understanding, reveals different interpretations, and makes reading more social and enjoyable.',
    },
    {
      'title': 'Digital vs Physical Books: Making the Right Choice',
      'content':
          'Both formats have advantages. Physical books provide a tactile experience and no screen time, while digital books offer convenience and portability. Consider using both depending on the situation and personal preference.',
    },
    {
      'title': 'Encouraging Younger Siblings to Read',
      'content':
          'Help younger brothers or sisters develop reading habits by reading aloud to them, choosing engaging picture books, making reading time fun, and being a reading role model. Your enthusiasm for books can inspire them.',
    },
    {
      'title': 'Understanding Different Reading Speeds',
      'content':
          'Reading speed varies by person and material. Do not worry if you read slower than others. Focus on comprehension rather than speed. With practice, your reading pace will naturally improve while maintaining understanding.',
    },
    {
      'title': 'Taking Effective Reading Notes',
      'content':
          'Enhance learning by taking notes while reading. Highlight key points, write questions in margins, summarize chapters, and note unfamiliar vocabulary. These notes help with retention and provide useful review material.',
    },
  ];

  static const List<Map<String, String>> _dragonBoatFestivalArticles = [
    {
      'title': 'The History of Dragon Boat Festival',
      'content':
          'Dragon Boat Festival, also called Duanwu Festival, has over 2000 years of history. It commemorates the ancient poet Qu Yuan who drowned himself in the Miluo River. People held dragon boat races and threw rice dumplings into the water to honor his memory.',
    },
    {
      'title': 'Traditional Foods of Duanwu Festival',
      'content':
          'Zongzi, glutinous rice dumplings wrapped in bamboo leaves, are the iconic food of Dragon Boat Festival. Different regions have various filling styles including sweet red bean paste, savory pork, or egg yolk. Making zongzi is a cherished family tradition.',
    },
    {
      'title': 'Dragon Boat Racing: Teamwork and Tradition',
      'content':
          'Dragon boat racing requires synchronized paddling and teamwork. Teams train for months to compete in festivals. The sport teaches cooperation, discipline, and the importance of working together toward a common goal.',
    },
    {
      'title': 'Cultural Significance of the Festival',
      'content':
          'Beyond honoring Qu Yuan, Dragon Boat Festival marks the beginning of summer and focuses on health and disease prevention. Traditional practices include wearing sachets filled with herbs, hanging mugwort leaves, and drinking realgar wine.',
    },
    {
      'title': 'Making Traditional Zongzi at Home',
      'content':
          'Learn to make zongzi with your family. Prepare glutinous rice, bamboo leaves, and your choice of fillings. Master the wrapping technique, tie with strings, and boil for several hours. Homemade zongzi taste especially delicious.',
    },
    {
      'title': 'Festival Activities for Students',
      'content':
          'Schools often organize special activities for Dragon Boat Festival. Participate in cultural exhibitions, calligraphy contests, traditional craft workshops, and storytelling sessions about Qu Yuan to deepen understanding of Chinese culture.',
    },
    {
      'title': 'The Legend of Qu Yuan',
      'content':
          'Qu Yuan was a patriotic poet and statesman of ancient China. When his state was conquered, he drowned himself in despair. His integrity, patriotism, and literary talent continue to inspire people today, making him a cultural hero.',
    },
    {
      'title': 'Modern Celebrations of an Ancient Festival',
      'content':
          'While maintaining traditions, Dragon Boat Festival has evolved. International dragon boat competitions attract teams worldwide. The festival promotes cultural exchange, sports participation, and preserves intangible cultural heritage.',
    },
    {
      'title': 'Health and Wellness During Duanwu',
      'content':
          'The festival emphasizes health preservation as summer begins. Traditional practices like wearing herbal sachets, drinking medicinal teas, and taking herbal baths are believed to prevent diseases and ward off evil spirits.',
    },
  ];

  static const List<Map<String, String>> _childrensDayArticles = [
    {
      'title': 'The Importance of Children\'s Day',
      'content':
          'International Children\'s Day on June 1st celebrates childhood and promotes children\'s rights worldwide. It is a day to recognize the importance of providing children with education, protection, and opportunities to develop their full potential.',
    },
    {
      'title': 'Fun Educational Activities for Children\'s Day',
      'content':
          'Children\'s Day activities should balance fun and learning. Organize science experiments, art projects, outdoor games, storytelling sessions, and talent shows. These activities encourage creativity, teamwork, and self-expression.',
    },
    {
      'title': 'Celebrating Childhood Milestones',
      'content':
          'Use Children\'s Day to reflect on growth and achievements. Look through old photos, measure how much you have grown, discuss new skills learned, and set goals for the coming year. Celebrate progress and personal development.',
    },
    {
      'title': 'The Gift of Time: Quality Family Moments',
      'content':
          'The best gift on Children\'s Day is not expensive toys but quality time with family. Plan activities everyone enjoys like picnics, museum visits, or game nights. Shared experiences create lasting memories.',
    },
    {
      'title': 'Understanding Children\'s Rights and Responsibilities',
      'content':
          'Children\'s Day is an opportunity to learn about children\'s rights including education, protection, health care, and expression. Equally important are responsibilities like respecting others, caring for the environment, and pursuing education.',
    },
    {
      'title': 'Creative Expression on Children\'s Day',
      'content':
          'Encourage artistic expression through drawing, painting, music, dance, or writing. Children\'s Day performances allow students to showcase talents and build confidence. Every child has unique abilities worth celebrating.',
    },
    {
      'title': 'Building Friendships and Social Skills',
      'content':
          'Children\'s Day group activities teach valuable social skills. Learn to share, cooperate, resolve conflicts, and appreciate differences. These skills are essential for success in school and life.',
    },
    {
      'title': 'Outdoor Play and Physical Activity',
      'content':
          'Physical activity is crucial for healthy development. Children\'s Day is perfect for outdoor games like relay races, treasure hunts, or sports tournaments. Active play improves fitness, coordination, and mood.',
    },
    {
      'title': 'Kindness and Helping Others',
      'content':
          'Teach the value of kindness on Children\'s Day. Visit elderly care homes, donate toys to less fortunate children, or help with community service. Acts of kindness develop empathy and social responsibility.',
    },
    {
      'title': 'Dreams and Aspirations for the Future',
      'content':
          'Children\'s Day is a time to dream big. Talk about future career aspirations, places you want to visit, and goals you want to achieve. Parents and teachers should encourage children to pursue their dreams with determination.',
    },
  ];

  static const List<Map<String, String>> _drowningPreventionArticles = [
    {
      'title': 'Water Safety Rules Everyone Should Know',
      'content':
          'Never swim alone or without adult supervision. Always swim in designated areas with lifeguards present. Understand your swimming ability and do not venture beyond your skill level. These basic rules can prevent most drowning accidents.',
    },
    {
      'title': 'Recognizing Drowning Signs',
      'content':
          'Drowning often happens silently without splashing or calling for help. Warning signs include head low in water, mouth at water level gasping, glassy eyes, or vertical body position. If you see these signs, alert an adult or lifeguard immediately.',
    },
    {
      'title': 'The Danger of Natural Water Bodies',
      'content':
          'Lakes, rivers, and oceans are more dangerous than pools due to currents, unclear water, varying depths, and hidden obstacles. Never swim in unfamiliar natural water without checking conditions first and having experienced supervision.',
    },
    {
      'title': 'Swimming Skills: Essential for Safety',
      'content':
          'Learning to swim is a life-saving skill. Take formal swimming lessons from qualified instructors. Practice regularly to maintain proficiency. Even good swimmers should respect water and follow safety rules.',
    },
    {
      'title': 'Life Jackets and Flotation Devices',
      'content':
          'Always wear properly fitted life jackets during water activities like boating. Choose Coast Guard approved devices appropriate for your weight. Inflatable toys are not safety devices and should not be relied upon.',
    },
    {
      'title': 'What to Do If Someone Is Drowning',
      'content':
          'If someone is drowning, do not jump in unless you are a trained lifeguard. Call for help immediately. Throw a flotation device or extend a pole if available. Remember: Reach, Throw, Row, but do not Go.',
    },
    {
      'title': 'Pool Safety for Home and Public Pools',
      'content':
          'Home pools should have secure fencing with self-closing gates. Remove pool covers completely before swimming. Follow pool rules, walk instead of run, and never swim during thunderstorms or after consuming alcohol.',
    },
    {
      'title': 'Beach Safety and Ocean Awareness',
      'content':
          'At the beach, swim near lifeguard stations and pay attention to warning flags. Be aware of rip currents and undertows. If caught in a rip current, swim parallel to shore until free, then swim back to land.',
    },
    {
      'title': 'Supervision: The Key to Prevention',
      'content':
          'Constant adult supervision is crucial for preventing drowning. Designated water watchers should avoid distractions like phones. Children should always be within arm\'s reach in water, and teenagers need supervision too.',
    },
    {
      'title': 'Emergency Response and CPR',
      'content':
          'Learn CPR and basic first aid. In drowning emergencies, every second counts. Call emergency services immediately while starting rescue efforts. CPR training can make you prepared to save a life.',
    },
  ];

  static const List<Map<String, String>> _nationalSecurityArticles = [
    {
      'title': 'Understanding National Security Education',
      'content':
          'National security is not just about military defense. It includes political, economic, cultural, social, and cyber security. As citizens, understanding these aspects helps us contribute to a safe and stable society.',
    },
    {
      'title': 'Cyber Security Awareness for Students',
      'content':
          'In the digital age, cyber security is crucial. Protect personal information online, use strong passwords, be cautious of phishing emails, and report suspicious activities. Your online behavior affects both personal and national security.',
    },
    {
      'title': 'Recognizing and Reporting Suspicious Activities',
      'content':
          'Citizens play a role in maintaining security by staying vigilant. If you notice unusual activities or suspicious behavior, report to appropriate authorities. Early detection can prevent potential threats.',
    },
    {
      'title': 'The Importance of Information Security',
      'content':
          'Protect sensitive information about critical infrastructure, government operations, and defense. Be careful what you share on social media. Seemingly harmless information can be valuable to those with malicious intent.',
    },
    {
      'title': 'Cultural Security and National Identity',
      'content':
          'Preserving cultural heritage and values is part of national security. Appreciate traditional culture, respect national symbols, and resist cultural infiltration that undermines national unity and values.',
    },
    {
      'title': 'Economic Security in Daily Life',
      'content':
          'Economic security affects everyone. Support domestic products, be aware of economic frauds, understand the importance of financial stability, and make informed decisions as consumers contributing to national economic health.',
    },
    {
      'title': 'Social Security and Community Safety',
      'content':
          'Social stability is fundamental to national security. Build harmonious communities, respect diversity, resolve conflicts peacefully, and participate in community activities that promote unity and mutual understanding.',
    },
    {
      'title': 'Environmental Security and Sustainability',
      'content':
          'Environmental degradation threatens national security. Protect natural resources, reduce pollution, practice sustainable living, and support environmental policies. A healthy environment ensures future generations\' wellbeing.',
    },
    {
      'title': 'Emergency Preparedness and Response',
      'content':
          'Be prepared for emergencies including natural disasters and security threats. Know evacuation routes, have emergency supplies, understand warning systems, and follow official instructions during crises.',
    },
  ];

  static const List<Map<String, String>> _nationalDayArticles = [
    {
      'title': 'Celebrating National Day with Pride',
      'content':
          'National Day commemorates the founding of our nation and celebrates national achievements. It is a time to reflect on the country\'s progress, honor those who built the nation, and renew commitment to contributing to its future.',
    },
    {
      'title': 'The History Behind National Day',
      'content':
          'Understanding the historical events that led to national founding deepens appreciation for the holiday. Learn about key figures, important battles, significant decisions, and the sacrifices made to establish the nation.',
    },
    {
      'title': 'National Symbols and Their Meanings',
      'content':
          'National flags, emblems, and anthems represent a country\'s identity and values. Understanding their symbolism fosters patriotism and respect. Learn the proper way to display and honor national symbols.',
    },
    {
      'title': 'Patriotic Activities for Students',
      'content':
          'Celebrate National Day through meaningful activities: visit historical sites, attend flag-raising ceremonies, watch patriotic films, create artwork inspired by national themes, or volunteer for community service projects.',
    },
    {
      'title': 'Achievements and Progress Over the Years',
      'content':
          'National Day is an opportunity to review national achievements in technology, economy, culture, and social development. Understanding progress helps appreciate the present and inspires contribution to future advancement.',
    },
    {
      'title': 'Cultural Performances and Celebrations',
      'content':
          'National Day festivities include parades, performances, and fireworks. These celebrations showcase cultural diversity, military strength, and national unity. Participating in or attending these events strengthens national identity.',
    },
    {
      'title': 'Family Time During National Day Holiday',
      'content':
          'Use the National Day holiday for family bonding. Share stories about family history, discuss national heritage, visit museums together, or travel to explore different regions and appreciate the country\'s diversity.',
    },
    {
      'title': 'Respecting Veterans and National Heroes',
      'content':
          'National Day honors those who served the country. Show respect to veterans, learn about national heroes\' stories, visit memorials, and understand the sacrifices made for peace and prosperity.',
    },
    {
      'title': 'Being a Responsible Citizen',
      'content':
          'Patriotism means more than celebrating National Day. It requires being a responsible citizen year-round: following laws, participating in civic duties, respecting others, protecting the environment, and contributing to society.',
    },
    {
      'title': 'Looking Forward: Future Goals and Dreams',
      'content':
          'National Day is also about looking forward. Think about how you can contribute to national development, what career path serves both personal and national interests, and what dreams you have for the country\'s future.',
    },
  ];

  static const List<Map<String, String>> _teachersDayArticles = [
    {
      'title': 'The Significance of Teacher\'s Day',
      'content':
          'Teacher\'s Day honors educators who shape future generations. Teachers do more than impart knowledge; they inspire, guide, and influence students\' character development. This day recognizes their invaluable contribution to society.',
    },
    {
      'title': 'Expressing Gratitude to Teachers',
      'content':
          'Show appreciation to teachers through sincere gestures. A heartfelt thank you note, good behavior in class, or improved academic effort means more than expensive gifts. Teachers value knowing they have made a positive impact.',
    },
    {
      'title': 'Teachers Who Changed History',
      'content':
          'Throughout history, great teachers influenced civilization. Confucius, Socrates, and many others shaped philosophical thought. Learn about famous teachers and how their educational approaches impacted generations of students.',
    },
    {
      'title': 'The Challenges Teachers Face',
      'content':
          'Teaching is demanding work requiring patience, dedication, and continuous learning. Teachers manage diverse classrooms, adapt to educational changes, and balance administrative duties while focusing on student success. Understanding these challenges builds empathy.',
    },
    {
      'title': 'Becoming a Lifelong Learner',
      'content':
          'The best way to honor teachers is embracing lifelong learning. Apply what teachers taught, pursue knowledge independently, and pass on learning to others. Education does not end with school; it is a continuous journey.',
    },
    {
      'title': 'Different Teaching Styles and Methods',
      'content':
          'Teachers use various approaches: some lecture, others facilitate discussion, some use technology, others prefer hands-on activities. Understanding different teaching styles helps students adapt and maximize learning from each teacher.',
    },
    {
      'title': 'Building Positive Teacher-Student Relationships',
      'content':
          'Strong teacher-student relationships enhance learning. Show respect, communicate openly, participate actively, ask questions when confused, and accept constructive feedback. Positive relationships create better educational experiences.',
    },
    {
      'title': 'The Future of Education and Teaching',
      'content':
          'Education evolves with technology and society. Online learning, AI tutors, and personalized education are emerging. However, human teachers remain irreplaceable for providing mentorship, inspiration, and emotional support.',
    },
    {
      'title': 'Memorable Lessons from Teachers',
      'content':
          'Reflect on lessons that impacted you beyond academics. Perhaps a teacher taught resilience during difficult times, encouraged you to pursue a passion, or simply believed in your potential. These lessons shape who you become.',
    },
    {
      'title': 'Considering Teaching as a Career',
      'content':
          'Teaching is a noble profession that shapes society. If you love learning, enjoy helping others, and want to make a lasting impact, consider becoming a teacher. The world always needs dedicated educators.',
    },
  ];
}
