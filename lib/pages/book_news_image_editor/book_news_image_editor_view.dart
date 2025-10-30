import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'book_news_image_editor_logic.dart';

class BookNewsImageEditorView extends StatelessWidget {
  const BookNewsImageEditorView({super.key});

  @override
  Widget build(BuildContext context) {
    final logic = Get.find<BookNewsImageEditorLogic>();
    final GlobalKey repaintKey = GlobalKey();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        title: Text(
          logic.isReadOnly ? 'View Image' : 'Edit Image',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          Obx(
            () => IconButton(
              icon:
                  logic.isSaving.value
                      ? SizedBox(
                        width: 20.w,
                        height: 20.h,
                        child: const CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.blue,
                          ),
                        ),
                      )
                      : const Icon(Icons.save, color: Colors.blue),
              onPressed:
                  logic.isSaving.value
                      ? null
                      : () => logic.saveImage(repaintKey),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              color: Colors.grey[200],
              child: Center(child: _buildImageEditArea(logic, repaintKey)),
            ),
          ),
          if (!logic.isReadOnly) _buildEditToolbar(logic),
        ],
      ),
    );
  }

  Widget _buildImageEditArea(
    BookNewsImageEditorLogic logic,
    GlobalKey repaintKey,
  ) {
    if (logic.imageEntity == null) {
      return const Text('No image selected');
    }

    return RepaintBoundary(
      key: repaintKey,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return FutureBuilder<ImageInfo>(
            future: _getImageInfo(logic.imageEntity!.imagePath),
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return const CircularProgressIndicator();
              }

              final imageInfo = snapshot.data!;
              final imageAspectRatio =
                  imageInfo.image.width / imageInfo.image.height;
              final containerWidth = constraints.maxWidth;
              final containerHeight = constraints.maxHeight;

              double displayWidth;
              double displayHeight;

              if (containerWidth / containerHeight > imageAspectRatio) {
                displayHeight = containerHeight;
                displayWidth = displayHeight * imageAspectRatio;
              } else {
                displayWidth = containerWidth;
                displayHeight = displayWidth / imageAspectRatio;
              }

              WidgetsBinding.instance.addPostFrameCallback((_) {
                logic.updateImageSize(displayWidth, displayHeight);
              });

              return SizedBox(
                width: displayWidth,
                height: displayHeight,
                child: Stack(
                  children: [
                    Image.asset(
                      logic.imageEntity!.imagePath,
                      width: displayWidth,
                      height: displayHeight,
                      fit: BoxFit.contain,
                    ),
                    if (!logic.isReadOnly)
                      Obx(
                        () => Positioned(
                          left: logic.textPosition.value.dx,
                          top: logic.textPosition.value.dy,
                          child: GestureDetector(
                            onPanUpdate: logic.onTextDrag,
                            child: Text(
                              logic.titleText.value.isEmpty
                                  ? 'Tap to edit'
                                  : logic.titleText.value,
                              style: TextStyle(
                                color: logic.textColor.value,
                                fontSize: logic.fontSize.value,
                                fontWeight: logic.fontWeight.value,
                                letterSpacing: logic.letterSpacing.value,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  Future<ImageInfo> _getImageInfo(String assetPath) {
    final completer = Completer<ImageInfo>();
    final imageStream = AssetImage(assetPath).resolve(ImageConfiguration.empty);
    late ImageStreamListener listener;
    listener = ImageStreamListener((info, _) {
      completer.complete(info);
      imageStream.removeListener(listener);
    });
    imageStream.addListener(listener);
    return completer.future;
  }

  Widget _buildEditToolbar(BookNewsImageEditorLogic logic) {
    return Container(
      height: 300.h,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.all(16.w),
        child: Padding(
          padding: EdgeInsets.only(bottom: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Title Text',
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[700],
                ),
              ),
              SizedBox(height: 8.h),
              Obx(
                () => TextField(
                  controller: TextEditingController(text: logic.titleText.value)
                    ..selection = TextSelection.fromPosition(
                      TextPosition(offset: logic.titleText.value.length),
                    ),
                  onChanged: logic.updateTitleText,
                  decoration: InputDecoration(
                    hintText: 'Enter title text',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 8.h,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 16.h),
              Obx(
                () => _buildSliderRow(
                  'Font Size',
                  logic.fontSize.value,
                  12.0,
                  72.0,
                  logic.updateFontSize,
                ),
              ),
              SizedBox(height: 12.h),
              Obx(
                () => _buildSliderRow(
                  'Spacing',
                  logic.letterSpacing.value,
                  -5.0,
                  20.0,
                  logic.updateLetterSpacing,
                ),
              ),
              SizedBox(height: 12.h),
              _buildColorRow('Text Color', logic),
              SizedBox(height: 12.h),
              _buildFontWeightRow(logic),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSliderRow(
    String label,
    double value,
    double min,
    double max,
    Function(double) onChanged,
  ) {
    return Row(
      children: [
        SizedBox(
          width: 80.w,
          child: Text(
            label,
            style: TextStyle(fontSize: 14.sp, color: Colors.grey[700]),
          ),
        ),
        Expanded(
          child: Slider(
            value: value,
            min: min,
            max: max,
            onChanged: onChanged,
            activeColor: Colors.blue,
          ),
        ),
        SizedBox(
          width: 45.w,
          child: Text(
            min < 0 ? value.toStringAsFixed(1) : value.toStringAsFixed(0),
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }

  Widget _buildColorRow(String label, BookNewsImageEditorLogic logic) {
    final colors = [
      Colors.white,
      Colors.black,
      Colors.red,
      Colors.blue,
      Colors.green,
      Colors.yellow,
      Colors.orange,
      Colors.purple,
    ];

    return Row(
      children: [
        SizedBox(
          width: 80.w,
          child: Text(
            label,
            style: TextStyle(fontSize: 14.sp, color: Colors.grey[700]),
          ),
        ),
        Expanded(
          child: SizedBox(
            height: 40.h,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: colors.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    logic.updateTextColor(colors[index]);
                  },
                  child: Obx(() {
                    final isSelected = logic.textColor.value == colors[index];
                    return Container(
                      width: 36.w,
                      height: 36.h,
                      margin: EdgeInsets.only(right: 8.w),
                      decoration: BoxDecoration(
                        color: colors[index],
                        border: Border.all(
                          color: isSelected ? Colors.blue : Colors.grey[300]!,
                          width: isSelected ? 3 : 1,
                        ),
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    );
                  }),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFontWeightRow(BookNewsImageEditorLogic logic) {
    return Row(
      children: [
        SizedBox(
          width: 80.w,
          child: Text(
            'Style',
            style: TextStyle(fontSize: 14.sp, color: Colors.grey[700]),
          ),
        ),
        Obx(
          () => Row(
            children: [
              _buildStyleButton(
                'Normal',
                logic.fontWeight.value == FontWeight.normal,
                () => logic.toggleFontWeight(),
              ),
              SizedBox(width: 8.w),
              _buildStyleButton(
                'Bold',
                logic.fontWeight.value == FontWeight.bold,
                () => logic.toggleFontWeight(),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStyleButton(String label, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue : Colors.grey[200],
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14.sp,
            color: isSelected ? Colors.white : Colors.black,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
