import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:book_news/pages/book_news_content/book_news_content_logic.dart';

class BookNewsContentView extends GetView<BookNewsContentLogic> {
  const BookNewsContentView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FA),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 12.w),
                padding: EdgeInsets.symmetric(vertical: 8.h),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Row(
                  children: [
                    _buildSideCategory(),
                    Expanded(child: _buildArticleList()),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      height: 220.h,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/bg/bg_reading_idea.png'),
          fit: BoxFit.cover,
          alignment: Alignment.topRight,
        ),
      ),
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 40.h),
          Text(
            'Content',
            style: TextStyle(
              fontSize: 22.sp,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1A1A1A),
              height: 1.2,
            ),
          ),
          Text(
            'Library',
            style: TextStyle(
              fontSize: 22.sp,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1A1A1A),
              height: 1.2,
            ),
          ),
          SizedBox(height: 12.h),
          Text(
            'Learn and improve',
            style: TextStyle(
              fontSize: 12.sp,
              color: const Color(0xFF666666),
              height: 1.3,
            ),
          ),
          Text(
            'while collecting',
            style: TextStyle(
              fontSize: 12.sp,
              color: const Color(0xFF666666),
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSideCategory() {
    return Container(
      width: 94.w,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          right: BorderSide(width: 1.w, color: const Color(0xFFF2F2F2)),
        ),
      ),
      child: Obx(() {
        final selectedIndex = controller.selectedCategory.value;
        return ListView.builder(
          padding: EdgeInsets.zero,
          itemCount: controller.categories.length,
          itemBuilder: (context, index) {
            final isSelected = selectedIndex == index;
            final category = controller.categories[index];
            return GestureDetector(
              onTap: () => controller.onCategoryTap(index),
              child: Stack(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      vertical: 8.h,
                      horizontal: 12.w,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.white : Colors.transparent,
                    ),
                    child: Text(
                      category.name,
                      textAlign: TextAlign.left,
                      maxLines: 2,
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.w400,
                        color:
                            isSelected
                                ? const Color(0xFF333333)
                                : const Color(0xFF666666),
                        height: 1.3,
                      ),
                    ),
                  ),
                  Positioned(
                    left: 0,
                    top: 0,
                    bottom: 0,
                    child: Center(
                      child: Container(
                        width: 5.w,
                        height: 24.h,
                        decoration: BoxDecoration(
                          color:
                              isSelected
                                  ? const Color(0xFF00BCD4)
                                  : Colors.transparent,
                          borderRadius: BorderRadius.circular(2.r),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      }),
    );
  }

  Widget _buildArticleList() {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      if (controller.articles.isEmpty) {
        return Center(
          child: Text(
            'No articles available',
            style: TextStyle(fontSize: 14.sp, color: const Color(0xFF999999)),
          ),
        );
      }

      return Container(
        color: Colors.white,
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
        child: ListView.separated(
          padding: EdgeInsets.zero,
          itemCount: controller.articles.length,
          separatorBuilder: (context, index) => SizedBox(height: 16.h),
          itemBuilder: (context, index) {
            return _buildArticleCard(index);
          },
        ),
      );
    });
  }

  Widget _buildArticleCard(int index) {
    final article = controller.articles[index];

    return GestureDetector(
      onTap: () => controller.onArticleTap(article.id!),
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              article.title,
              style: TextStyle(
                fontSize: 15.sp,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF333333),
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              article.content,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 13.sp,
                height: 1.5,
                color: const Color(0xFF666666),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
