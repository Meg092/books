import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:book_news/pages/book_news_tab/book_news_tab_logic.dart';
import 'package:book_news/pages/book_news_home/book_news_home_view.dart';
import 'package:book_news/pages/book_news_resources/book_news_resources_view.dart';
import 'package:book_news/pages/book_news_content/book_news_content_view.dart';
import 'package:book_news/pages/book_news_settings/book_news_settings_view.dart';

class BookNewsTabView extends GetView<BookNewsTabLogic> {
  const BookNewsTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        body: IndexedStack(
          index: controller.currentIndex.value,
          children: const [
            BookNewsHomeView(),
            // BookNewsResourcesView(),
            BookNewsContentView(),
            BookNewsSettingsView(),
          ],
        ),
        bottomNavigationBar: _buildBottomNavigationBar(),
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Container(
          height: 60.h,
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildTabItem(
                0,
                'Home',
                'assets/tab/tab_home_inactive.png',
                'assets/tab/tab_home_active.png',
              ),
              // _buildTabItem(
              //   1,
              //   'Resources',
              //   'assets/tab/tab_library_inactive.png',
              //   'assets/tab/tab_library_active.png',
              // ),
              _buildTabItem(
                1,
                'Content',
                'assets/tab/tab_books_inactive.png',
                'assets/tab/tab_books_active.png',
              ),
              _buildTabItem(
                2,
                'Settings',
                'assets/tab/tab_settings_inactive.png',
                'assets/tab/tab_settings_active.png',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabItem(
    int index,
    String label,
    String inactiveIcon,
    String activeIcon,
  ) {
    final isActive = controller.currentIndex.value == index;
    return GestureDetector(
      onTap: () => controller.onTabTap(index),
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              isActive ? activeIcon : inactiveIcon,
              width: 24.w,
              height: 24.w,
            ),
            SizedBox(height: 4.h),
            Text(
              label,
              style: TextStyle(
                fontSize: 10.sp,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                color:
                    isActive
                        ? const Color(0xFF4A90E2)
                        : const Color(0xFF999999),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

