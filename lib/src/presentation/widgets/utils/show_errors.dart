import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:profhunteruikit/uikit.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Future<void> showErrorDialog(BuildContext context, String error) {
  final theme = CustomTheme.of(context);

  return showDialog<void>(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        title: Text(
          'Ошибка',
          style: CustomStyles.nunitoMedium24.copyWith(
            color: theme.palette.error,
          ),
        ),
        content: Text(
          'Что-то пошло не так',
          style: CustomStyles.nunitoMedium16.copyWith(
            color: theme.palette.text,
          ),
        ),
        actions: [
          Row(
            mainAxisAlignment: .center,
            children: [
              _ErrorDialogButton(
                text: 'Подробнее',
                width: 145.w,
                theme: theme,
                onPressed: () {
                  Get.back();
                  _showErrorDetailsDialog(context, error, theme);
                },
              ),
              SizedBox(width: 12.w),
              _ErrorDialogButton(
                text: 'Ок',
                width: 60.w,
                theme: theme,
                onPressed: () => Get.back(),
              ),
            ],
          ),
        ],
      );
    },
  );
}

Future<void> _showErrorDetailsDialog(
    BuildContext context,
    String error,
    CustomTheme theme,
    ) {
  return showDialog<void>(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        title: Text(
          'Подробности',
          style: CustomStyles.nunitoMedium24.copyWith(
            color: theme.palette.text,
          ),
        ),
        content: SingleChildScrollView(
          child: Text(
            error,
            style: CustomStyles.nunitoMedium16.copyWith(
              color: theme.palette.text,
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              'Закрыть',
              style: CustomStyles.nunitoMedium22.copyWith(
                color: theme.palette.text,
              ),
            ),
          ),
        ],
      );
    },
  );
}

class _ErrorDialogButton extends StatelessWidget {
  const _ErrorDialogButton({
    required this.text,
    required this.width,
    required this.theme,
    required this.onPressed,
  });

  final String text;
  final double width;
  final CustomTheme theme;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: 36.h,
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          backgroundColor: theme.palette.error,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
            side: BorderSide(
              width: 1.r,
              color: theme.palette.border,
            ),
          ),
          padding: EdgeInsets.zero,
        ),
        child: Text(
          text,
          style: CustomStyles.nunitoMedium22.copyWith(
            color: theme.palette.onBlue,
          ),
        ),
      ),
    );
  }
}