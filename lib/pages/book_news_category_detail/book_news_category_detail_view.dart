import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:book_news/pages/book_news_category_detail/book_news_category_detail_logic.dart';
import 'package:book_news/db_book_news/book_news_entity.dart';

class BookNewsCategoryDetailView extends GetView<BookNewsCategoryDetailLogic> {
  const BookNewsCategoryDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Color(0xFF1A1A1A)),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'Recommend',
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF1A1A1A),
          ),
        ),
        centerTitle: true,
      ),
      body: Row(
        children: [_buildSideCategory(), Expanded(child: _buildContentGrid())],
      ),
    );
  }

  Widget _buildSideCategory() {
    return Container(
      width: 100.w,
      color: const Color(0xFFF5F5F5),
      child: Obx(() {
        if (controller.categories.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        return ListView.builder(
          itemCount: controller.categories.length,
          itemBuilder: (context, index) {
            return Obx(() {
              final isSelected =
                  controller.selectedCategoryIndex.value == index;
              final category = controller.categories[index];
              return GestureDetector(
                onTap: () => controller.onCategoryTap(index),
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.white : Colors.transparent,
                    border: Border(
                      left: BorderSide(
                        width: 3.w,
                        color:
                            isSelected
                                ? const Color(0xFF4A90E2)
                                : Colors.transparent,
                      ),
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.only(left: 12.w),
                    child: Text(
                      category.name,
                      textAlign: TextAlign.start,
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.w400,
                        color:
                            isSelected
                                ? const Color(0xFF1A1A1A)
                                : const Color(0xFF666666),
                      ),
                    ),
                  ),
                ),
              );
            });
          },
        );
      }),
    );
  }

  Widget _buildContentGrid() {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.all(12.w),
      child: Obx(() {
        if (controller.isLoading.value && controller.images.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.images.isEmpty) {
          return const Center(child: Text('No images available'));
        }

        return GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12.w,
            mainAxisSpacing: 12.h,
            childAspectRatio: 0.85,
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFE0E0E0),
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(12.r),
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(12.r),
                  ),
                  child: Image.asset(
                    image.imagePath,
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Center(
                        child: Icon(
                          Icons.image_outlined,
                          size: 40.w,
                          color: const Color(0xFFBDBDBD),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(12.w),
              child: Text(
                image.title,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF333333),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
