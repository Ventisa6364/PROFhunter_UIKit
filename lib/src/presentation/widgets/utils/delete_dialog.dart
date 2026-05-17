import 'package:flutter/material.dart';
import 'package:get/get.dart';

Future<bool> showDeleteVacancyDialog() async {
  final result = await Get.dialog<bool>(
    AlertDialog(
      title: const Text('Удалить вакансию?'),
      content: const Text('Это действие нельзя будет отменить.'),
      actions: [
        TextButton(
          onPressed: () {
            Get.back(result: false);
          },
          child: const Text('Нет'),
        ),
        TextButton(
          onPressed: () {
            Get.back(result: true);
          },
          child: const Text('Да, удалить'),
        ),
      ],
    ),
    barrierDismissible: false,
  );

  return result ?? false;
}