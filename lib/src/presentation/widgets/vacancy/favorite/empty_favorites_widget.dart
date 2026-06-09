import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/uikit.dart';

class EmptyFavoritesWidget extends StatelessWidget {
  final CustomTheme theme;

  const EmptyFavoritesWidget({super.key, required this.theme});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 32.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.favorite_border_rounded,
              size: 56.r,
              color: theme.palette.textSecondary,
            ),
            SizedBox(height: 16.h),
            Text(
              'Пока нет избранных вакансий',
              textAlign: TextAlign.center,
              style: CustomStyles.nunitoMedium18.copyWith(
                color: theme.palette.text,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'Добавляй вакансии в избранное, чтобы быстро вернуться к ним позже',
              textAlign: TextAlign.center,
              style: CustomStyles.nunitoMedium14.copyWith(
                color: theme.palette.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}