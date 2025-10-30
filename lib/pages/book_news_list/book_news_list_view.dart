import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'book_news_list_logic.dart';

class BookNewsListView extends GetView<BookNewsListLogic> {
  const BookNewsListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Obx(
          () => controller.brakus.value
              ? const CircularProgressIndicator(color: Colors.cyan)
              : buildError(),
        ),
      ),
    );
  }

  Widget buildError() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            onPressed: () {
              controller.jafilq();
            },
            icon: const Icon(
              Icons.restart_alt,
              size: 50,
            ),
          ),
        ],
      ),
    );
  }
}
