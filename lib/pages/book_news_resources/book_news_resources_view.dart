import 'package:book_news/db_book_news/book_news_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:book_news/pages/book_news_resources/book_news_resources_logic.dart';

class BookNewsResourcesView extends GetView<BookNewsResourcesLogic> {
  const BookNewsResourcesView({super.key});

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
                    Expanded(child: _buildContentGrid()),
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
            'Handwritten',
            style: TextStyle(
              fontSize: 22.sp,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1A1A1A),
              height: 1.2,
            ),
          ),
          Text(
            'Micro Class',
            style: TextStyle(
              fontSize: 22.sp,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1A1A1A),
              height: 1.2,
            ),
          ),
          SizedBox(height: 12.h),
          Text(
            'Collect now and improve',
            style: TextStyle(
              fontSize: 12.sp,
              color: const Color(0xFF666666),
              height: 1.3,
            ),
          ),
          Text(
            'while learning',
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
        if (controller.isLoadingCategories.value) {
          return Center(
            child: CircularProgressIndicator(
              strokeWidth: 2.w,
              color: const Color(0xFF00BCD4),
            ),
          );
        }

        if (controller.categories.isEmpty) {
          return Center(
            child: Text(
              'No categories',
              style: TextStyle(fontSize: 12.sp, color: const Color(0xFF999999)),
            ),
          );
        }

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
                    constraints: BoxConstraints(minHeight: 52.h),
                    padding: EdgeInsets.symmetric(horizontal: 12.w),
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
                    bottom: 14.h,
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
        ).paddingOnly(top: 12.h);
      }),
    );
  }

  Widget _buildContentGrid() {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
      child: Obx(() {
        if (controller.isLoadingImages.value) {
          return Center(
            child: CircularProgressIndicator(
              strokeWidth: 3.w,
              color: const Color(0xFF00BCD4),
            ),
          );
        }

        if (controller.images.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.image_not_supported_outlined,
                  size: 64.w,
                  color: const Color(0xFFCCCCCC),
                ),
                SizedBox(height: 16.h),
                Text(
                  'No images available',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: const Color(0xFF999999),
                  ),
                ),
              ],
            ),
          );
        }

        return GridView.builder(
          padding: EdgeInsets.zero,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12.w,
            mainAxisSpacing: 16.h,
            childAspectRatio: 0.82,
          ),
          itemCount: controller.images.length,
          itemBuilder: (context, index) {
            return _buildTemplateCard(controller.images[index]);
          },
        );
      }),
    );
  }

  Widget _buildTemplateCard(ImageEntity image) {
    return GestureDetector(
      onTap: () => controller.onTemplateTap(image),
      child: Container(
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
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Container(
                margin: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(6.r),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(6.r),
                  child: Image.asset(
                    image.imagePath,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    errorBuilder: (context, error, stackTrace) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.broken_image_outlined,
                              size: 36.w,
                              color: const Color(0xFFC0C0C0),
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              'Load failed',
                              style: TextStyle(
                                fontSize: 10.sp,
                                color: const Color(0xFF999999),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(12.w, 0, 12.w, 12.h),
              child: Text(
                image.title,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xFF333333),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
