import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/uikit.dart';

class ResponsesEmptyState extends StatelessWidget {
  const ResponsesEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = CustomTheme.of(context);

    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 28.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 76.r,
              height: 76.r,
              decoration: BoxDecoration(
                color: theme.palette.blue.withAlpha(0x1f),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.inbox_outlined,
                color: theme.palette.blue,
                size: 36.r,
              ),
            ),
            SizedBox(height: 18.h),
            Text(
              'Пока нет откликов',
              textAlign: TextAlign.center,
              style: CustomStyles.nunitoMedium18.copyWith(
                color: theme.palette.text,
                fontSize: 20.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'Когда кандидаты начнут откликаться на ваши вакансии, они появятся здесь.',
              textAlign: TextAlign.center,
              style: CustomStyles.nunitoMedium14.copyWith(
                color: theme.palette.text.withAlpha(150),
                height: 1.35,
              ),
            ),
          ],
        ),
      ),
    );
  }
}