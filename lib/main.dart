import 'package:book_news/db_book_news/db_book_news.dart';
import 'package:book_news/pages/book_news_article_detail/book_news_article_detail_binding.dart';
import 'package:book_news/pages/book_news_article_detail/book_news_article_detail_view.dart';
import 'package:book_news/pages/book_news_category_detail/book_news_category_detail_binding.dart';
import 'package:book_news/pages/book_news_category_detail/book_news_category_detail_view.dart';
import 'package:book_news/pages/book_news_content/book_news_content_binding.dart';
import 'package:book_news/pages/book_news_content/book_news_content_view.dart';
import 'package:book_news/pages/book_news_home/book_news_home_binding.dart';
import 'package:book_news/pages/book_news_home/book_news_home_view.dart';
import 'package:book_news/pages/book_news_image_editor/book_news_image_editor_binding.dart';
import 'package:book_news/pages/book_news_image_editor/book_news_image_editor_view.dart';
import 'package:book_news/pages/book_news_list/book_news_list_binding.dart';
import 'package:book_news/pages/book_news_list/book_news_list_view.dart';
import 'package:book_news/pages/book_news_resources/book_news_resources_binding.dart';
import 'package:book_news/pages/book_news_resources/book_news_resources_item.dart';
import 'package:book_news/pages/book_news_resources/book_news_resources_view.dart';
import 'package:book_news/pages/book_news_settings/book_news_settings_binding.dart';
import 'package:book_news/pages/book_news_settings/book_news_settings_view.dart';
import 'package:book_news/pages/book_news_tab/book_news_tab_binding.dart';
import 'package:book_news/pages/book_news_tab/book_news_tab_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Color primaryColor = const Color(0xFF4A90E2);
Color bgColor = const Color(0xFFF5F8FA);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  await Get.putAsync(() => DB().init());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          getPages: Books,
          initialRoute: '/',
          theme: ThemeData(
            useMaterial3: true,
            primaryColor: primaryColor,
            scaffoldBackgroundColor: bgColor,
            colorScheme: ColorScheme.light(
              primary: primaryColor,
              surface: const Color(0xFFFFFFFF),
            ),
            appBarTheme: const AppBarTheme(
              elevation: 0,
              scrolledUnderElevation: 0,
              centerTitle: true,
              titleTextStyle: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Color(0xFF0F0F0F),
              ),
              backgroundColor: Colors.white,
              iconTheme: IconThemeData(size: 22, color: Color(0xFF0F0F0F)),
            ),
            bottomNavigationBarTheme: const BottomNavigationBarThemeData(
              selectedLabelStyle: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 12,
              ),
              unselectedLabelStyle: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 12,
              ),
              showSelectedLabels: true,
              showUnselectedLabels: true,
              selectedItemColor: Color(0xFF4A90E2),
              unselectedItemColor: Color(0xFF999999),
              elevation: 0,
              backgroundColor: Color(0xFFFFFFFF),
            ),
            inputDecorationTheme: const InputDecorationTheme(
              border: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
            ),
            dividerTheme: DividerThemeData(
              thickness: 1,
              color: Colors.grey[200],
            ),
          ),
        );
      },
    );
  }
}
List<GetPage<dynamic>> Books = [
  GetPage(
    name: '/',
    page: () => BookNewsListView(),
    binding: BookNewsListBinding(),
    transition: Transition.cupertino,
    popGesture: true,
    preventDuplicates: false,
  ),
  GetPage(
    name: '/book_news_tab',
    page: () => const BookNewsTabView(),
    binding: BookNewsTabBinding(),
    transition: Transition.cupertino,
    popGesture: true,
    preventDuplicates: false,
  ),
  GetPage(
    name: '/book_news_home',
    page: () => const BookNewsHomeView(),
    binding: BookNewsHomeBinding(),
    transition: Transition.cupertino,
    popGesture: true,
    preventDuplicates: false,
  ),
  GetPage(
    name: '/book_news_resources',
    page: () => const BookNewsResourcesView(),
    binding: BookNewsResourcesBinding(),
    transition: Transition.cupertino,
    popGesture: true,
    preventDuplicates: false,
  ),
  GetPage(
    name: '/book_news_resources_inner',
    page: () => BookNewsResourcesItem(),
    transition: Transition.cupertino,
    popGesture: true,
    preventDuplicates: false,
  ),
  GetPage(
    name: '/book_news_content',
    page: () => const BookNewsContentView(),
    binding: BookNewsContentBinding(),
    transition: Transition.cupertino,
    popGesture: true,
    preventDuplicates: false,
  ),
  GetPage(
    name: '/book_news_settings',
    page: () => const BookNewsSettingsView(),
    binding: BookNewsSettingsBinding(),
    transition: Transition.cupertino,
    popGesture: true,
    preventDuplicates: false,
  ),
  GetPage(
    name: '/book_news_category_detail',
    page: () => const BookNewsCategoryDetailView(),
    binding: BookNewsCategoryDetailBinding(),
    transition: Transition.cupertino,
    popGesture: true,
    preventDuplicates: false,
  ),
  GetPage(
    name: '/book_news_article_detail',
    page: () => const BookNewsArticleDetailView(),
    binding: BookNewsArticleDetailBinding(),
    transition: Transition.cupertino,
    popGesture: true,
    preventDuplicates: false,
  ),
  GetPage(
    name: '/book_news_image_editor',
    page: () => const BookNewsImageEditorView(),
    binding: BookNewsImageEditorBinding(),
    transition: Transition.cupertino,
    popGesture: true,
    preventDuplicates: false,
  ),
];