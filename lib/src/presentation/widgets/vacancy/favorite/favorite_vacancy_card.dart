import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/uikit.dart';

class FavoriteVacancyCard extends StatelessWidget {
  final String vacancyName;
  final String salary;
  final String employmentType;
  final String place;
  final String companyName;
  final CustomTheme theme;
  final VoidCallback onTap;
  final VoidCallback onFavoriteTap;

  const FavoriteVacancyCard({
    super.key,
    required this.vacancyName,
    required this.salary,
    required this.employmentType,
    required this.place,
    required this.companyName,
    required this.theme,
    required this.onTap,
    required this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: theme.palette.block,
      borderRadius: BorderRadius.circular(24.r),
      child: InkWell(
        borderRadius: BorderRadius.circular(24.r),
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(16.r),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24.r),
            border: Border.all(color: theme.palette.border, width: 1),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      vacancyName,
                      style: CustomStyles.nunitoMedium18.copyWith(
                        color: theme.palette.text,
                      ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  GestureDetector(
                    onTap: onFavoriteTap,
                    child: Icon(
                      Icons.favorite_rounded,
                      color: Colors.red,
                      size: 24.r,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 8.h),

              Text(
                salary,
                style: CustomStyles.nunitoMedium16.copyWith(
                  color: theme.palette.text,
                ),
              ),

              SizedBox(height: 12.h),

              Wrap(
                spacing: 8.w,
                runSpacing: 8.h,
                children: [
                  _ChipText(text: employmentType, theme: theme),
                  _ChipText(text: place, theme: theme),
                ],
              ),

              SizedBox(height: 12.h),

              Row(
                children: [
                  Icon(
                    Icons.business_rounded,
                    size: 18.r,
                    color: theme.palette.textSecondary,
                  ),
                  SizedBox(width: 6.w),
                  Expanded(
                    child: Text(
                      companyName,
                      overflow: TextOverflow.ellipsis,
                      style: CustomStyles.nunitoMedium14.copyWith(
                        color: theme.palette.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ChipText extends StatelessWidget {
  final String text;
  final CustomTheme theme;

  const _ChipText({required this.text, required this.theme});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: theme.palette.blue.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Text(
        text,
        style: CustomStyles.nunitoMedium14.copyWith(color: theme.palette.blue),
      ),
    );
  }
}
