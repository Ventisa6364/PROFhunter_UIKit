import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/uikit.dart';

class ResponsesErrorState extends StatelessWidget {
  final String error;
  final Future<void> Function() onRetry;

  const ResponsesErrorState({
    super.key,
    required this.error,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final theme = CustomTheme.of(context);

    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline_rounded,
              color: theme.palette.blue,
              size: 48.r,
            ),
            SizedBox(height: 16.h),
            Text(
              'Не удалось загрузить отклики',
              textAlign: TextAlign.center,
              style: CustomStyles.nunitoMedium18.copyWith(
                color: theme.palette.text,
                fontSize: 20.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              error,
              textAlign: TextAlign.center,
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
              style: CustomStyles.nunitoMedium14.copyWith(
                color: theme.palette.text.withAlpha(140),
                height: 1.35,
              ),
            ),
            SizedBox(height: 18.h),
            SizedBox(
              width: double.infinity,
              height: 48.h,
              child: CustomButton.filled(
                text: 'Повторить',
                onPressed: onRetry,
                theme: theme, height: 336.h, width: 48.w,
              ),
            ),
          ],
        ),
      ),
    );
  }
}