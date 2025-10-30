import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:book_news/pages/book_news_article_detail/book_news_article_detail_logic.dart';

class BookNewsArticleDetailView extends GetView<BookNewsArticleDetailLogic> {
  const BookNewsArticleDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Color(0xFF1A1A1A)),
          onPressed: () => Get.back(),
        ),
        title: Obx(() => Text(controller.articleTitle.value)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [_buildImage(), SizedBox(height: 20.h), _buildContent()],
        ),
      ),
    );
  }

  Widget _buildImage() {
    return Obx(
      () =>
          controller.articleImage.value.isEmpty
              ? Container(
                width: double.infinity,
                height: 180.h,
                decoration: BoxDecoration(
                  color: const Color(0xFFE0E0E0),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Center(
                  child: Icon(
                    Icons.image_outlined,
                    size: 60.w,
                    color: const Color(0xFFBDBDBD),
                  ),
                ),
              )
              : ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child: Image.asset(
                  controller.articleImage.value,
                  width: double.infinity,
                  height: 180.h,
                  fit: BoxFit.cover,
                ),
              ),
    );
  }

  Widget _buildContent() {
    return Obx(
      () => Text(
        controller.articleContent.value,
        style: TextStyle(
          fontSize: 15.sp,
          height: 1.8,
          color: const Color(0xFF333333),
        ),
      ),
    );
  }
}
