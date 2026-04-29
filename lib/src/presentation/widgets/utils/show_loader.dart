import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/uikit.dart';

Future<void> showBottomLoader2(BuildContext context) async {
  final theme = CustomTheme.of(context);

  return showDialog(
    barrierColor: Colors.black.withAlpha(30),
    context: context,
    barrierDismissible: false,
    builder: (_) {
      return Align(
        alignment: .bottomCenter,
        child: Padding(
          padding: .only(bottom: 32.h),
          child: Material(
            color: Colors.transparent,
            child: Container(
              padding: .symmetric(horizontal: 20.w, vertical: 16.h),
              decoration: BoxDecoration(
                color: theme.palette.background,
                borderRadius: .circular(16.r),
                boxShadow: [BoxShadow(blurRadius: 10.r, color: Colors.black26)],
              ),
              child: Row(
                mainAxisSize: .min,
                children: [
                  SizedBox(
                    width: 20.w,
                    height: 20.h,
                    child: CircularProgressIndicator(strokeWidth: 2.w),
                  ),
                  SizedBox(width: 12.w),
                  Text(
                    'Загрузка...',
                    style: CustomStyles.nunitoMedium16.copyWith(
                      color: theme.palette.text,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}

void hideLoader2(BuildContext context) {
  Navigator.of(context, rootNavigator: true).pop();
}
