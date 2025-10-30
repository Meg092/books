import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:book_news/pages/book_news_home/book_news_home_logic.dart';

class BookNewsHomeView extends GetView<BookNewsHomeLogic> {
  const BookNewsHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FA),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              _buildCategoryCards(),
              SizedBox(height: 30.h),
              _buildRecommendSection(),
              SizedBox(height: 60.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      height: 220.h,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/bg/bg_reading_laptop.png'),
          fit: BoxFit.cover,
          alignment: Alignment.topRight,
        ),
      ),
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 40.h),
          Text(
            'Book News',
            style: TextStyle(
              fontSize: 32.sp,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1A1A1A),
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Help children enhance',
            style: TextStyle(
              fontSize: 13.sp,
              color: const Color(0xFF666666),
              fontWeight: FontWeight.w400,
            ),
          ),
          Text(
            'hands-on abilities',
            style: TextStyle(
              fontSize: 13.sp,
              color: const Color(0xFF666666),
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryCards() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Row(
        children: [
          Expanded(
            child: _buildCategoryCard(
              'Font Header',
              'assets/icon_book_yellow.png',
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: _buildCategoryCard(
              'Handbook',
              'assets/icon_book_red.png',
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: _buildCategoryCard(
              'Blackboard',
              'assets/icon_black_board.png',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryCard(String title, String iconPath) {
    return GestureDetector(
      onTap: () => controller.onCategoryTap(title),
      child: Container(
        height: 108.h,
        padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              iconPath,
              width: 48.w,
              height: 48.w,
              fit: BoxFit.contain,
            ),
            SizedBox(height: 8.h),
            SizedBox(
              height: 20.h,
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF333333),
                  height: 1.h,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecommendSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Text(
            'Recommend',
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1A1A1A),
            ),
          ),
        ),
        SizedBox(height: 16.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  children: [
                    _buildTopicCard(
                      'Drowning Safety',
                      const Color(0xFFB3E5FC),
                      203.h,
                      'assets/empty_swimming.png',
                    ),
                    SizedBox(height: 12.h),
                    _buildTopicCard(
                      'Summer Vacation',
                      const Color(0xFFBBDEFB),
                      102.h,
                      'assets/empty_surfing.png',
                    ),
                  ],
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  children: [
                    _buildTopicCard(
                      'Teachers Day',
                      const Color(0xFFA5D6A7),
                      102.h,
                      'assets/empty_profile.png',
                    ),
                    SizedBox(height: 12.h),
                    _buildTopicCard(
                      'Book News',
                      const Color(0xFFD1C4E9),
                      203.h,
                      'assets/empty_reading.png',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTopicCard(
    String title,
    Color bgColor,
    double height,
    String imagePath,
  ) {
    return GestureDetector(
      onTap: () => controller.onTopicTap(title),
      child: Container(
        width: 166.w,
        height: height,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12.r),
          image: DecorationImage(
            image: AssetImage(imagePath),
            fit: BoxFit.fill,
            alignment: Alignment.bottomCenter,
          ),
        ),
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 15.sp,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1A1A1A),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
