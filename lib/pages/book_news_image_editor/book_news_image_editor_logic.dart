import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gal/gal.dart';
import 'package:book_news/db_book_news/book_news_entity.dart';

class BookNewsImageEditorLogic extends GetxController {
  ImageEntity? imageEntity;
  bool isReadOnly = false;

  final textPosition = const Offset(50, 50).obs;
  final titleText = ''.obs;
  final fontSize = 24.0.obs;
  final textColor = Colors.black.obs;
  final fontWeight = FontWeight.normal.obs;
  final letterSpacing = 0.0.obs;
  final isSaving = false.obs;

  double imageWidth = 0;
  double imageHeight = 0;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args != null && args['image'] != null) {
      imageEntity = args['image'] as ImageEntity;
      titleText.value = imageEntity?.title ?? '';
      isReadOnly = args['isReadOnly'] ?? false;
    }
  }

  void updateImageSize(double width, double height) {
    imageWidth = width;
    imageHeight = height;

    final textWidth = titleText.value.length * fontSize.value * 0.6;
    final textHeight = fontSize.value * 1.5;
    textPosition.value = Offset(
      (width - textWidth) / 2,
      (height - textHeight) / 2,
    );
  }

  void onTextDrag(DragUpdateDetails details) {
    var newPosition = textPosition.value + details.delta;

    final textWidth = titleText.value.length * fontSize.value * 0.6;
    final textHeight = fontSize.value * 1.5;

    if (newPosition.dx < 0) newPosition = Offset(0, newPosition.dy);
    if (newPosition.dy < 0) newPosition = Offset(newPosition.dx, 0);
    if (newPosition.dx + textWidth > imageWidth) {
      newPosition = Offset(imageWidth - textWidth, newPosition.dy);
    }
    if (newPosition.dy + textHeight > imageHeight) {
      newPosition = Offset(newPosition.dx, imageHeight - textHeight);
    }

    textPosition.value = newPosition;
  }

  void updateTitleText(String text) {
    titleText.value = text;
  }

  void updateFontSize(double size) {
    if (size >= 12.0 && size <= 72.0) {
      fontSize.value = size;
    }
  }

  void updateTextColor(Color color) {
    textColor.value = color;
  }

  void updateLetterSpacing(double spacing) {
    if (spacing >= -5.0 && spacing <= 20.0) {
      letterSpacing.value = spacing;
    }
  }

  void toggleFontWeight() {
    fontWeight.value =
        fontWeight.value == FontWeight.normal
            ? FontWeight.bold
            : FontWeight.normal;
  }

  Future<void> saveImage(GlobalKey repaintKey) async {
    if (isSaving.value) return;

    try {
      isSaving.value = true;

      final hasAccess = await Gal.hasAccess();
      if (!hasAccess) {
        final granted = await Gal.requestAccess();
        if (!granted) {
          Fluttertoast.showToast(
            msg: 'Storage permission is required to save images',
            gravity: ToastGravity.CENTER,
          );
          return;
        }
      }

      final boundary =
          repaintKey.currentContext?.findRenderObject()
              as RenderRepaintBoundary?;

      if (boundary == null) {
        throw Exception('Failed to get render boundary');
      }

      final image = await boundary.toImage(pixelRatio: 3.0);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);

      if (byteData == null) {
        throw Exception('Failed to convert image to bytes');
      }

      final Uint8List pngBytes = byteData.buffer.asUint8List();
      await Gal.putImageBytes(
        pngBytes,
        name: 'edited_image_${DateTime.now().millisecondsSinceEpoch}',
      );

      Fluttertoast.showToast(
        msg: 'Image saved successfully',
        gravity: ToastGravity.CENTER,
      );
      await Future.delayed(const Duration(milliseconds: 500));
      Get.back();
    } catch (e) {
      print('Error saving image: $e');
      String errorMessage = 'Failed to save image';
      if (e is GalException) {
        switch (e.type) {
          case GalExceptionType.accessDenied:
            errorMessage = 'Storage permission is required to save images';
            break;
          case GalExceptionType.notEnoughSpace:
            errorMessage = 'Not enough storage space';
            break;
          default:
            errorMessage = 'Failed to save image: ${e.type}';
        }
      }
      Fluttertoast.showToast(msg: errorMessage, gravity: ToastGravity.CENTER);
    } finally {
      isSaving.value = false;
    }
  }
}
