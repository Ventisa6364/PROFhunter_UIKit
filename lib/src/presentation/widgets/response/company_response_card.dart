import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/uikit.dart';

class CompanyResponseCard extends StatelessWidget {
  final String vacancyTitle;
  final String candidateName;
  final String candidateEmail;
  final DateTime created;
  final VoidCallback? onTap;

  const CompanyResponseCard({
    super.key,
    required this.vacancyTitle,
    required this.candidateName,
    required this.candidateEmail,
    required this.created,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = CustomTheme.of(context);

    return InkWell(
      borderRadius: .circular(24.r),
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: .all(16.r),
        decoration: BoxDecoration(
          color: theme.palette.block,
          borderRadius: .circular(24.r),
          border: Border.all(
            color: theme.palette.border,
          ),
        ),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Text(
              vacancyTitle,
              maxLines: 2,
              overflow: .ellipsis,
              style: CustomStyles.nunitoMedium18.copyWith(
                color: theme.palette.text,
                fontWeight: .w700,
              ),
            ),
            SizedBox(height: 12.h),
            Row(
              children: [
                Container(
                  width: 44.r,
                  height: 44.r,
                  decoration: BoxDecoration(
                    color: theme.palette.blue.withAlpha(0x1f),
                    shape: .circle,
                  ),
                  child: Icon(
                    Icons.person_rounded,
                    color: theme.palette.blue,
                    size: 24.r,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        candidateName,
                        maxLines: 1,
                        overflow: .ellipsis,
                        style: CustomStyles.nunitoMedium16.copyWith(
                          color: theme.palette.text,
                        ),
                      ),
                      SizedBox(height: 3.h),
                      Text(
                        candidateEmail,
                        maxLines: 1,
                        overflow: .ellipsis,
                        style: CustomStyles.nunitoMedium14.copyWith(
                          color: theme.palette.text.withAlpha(150),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 14.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ResponseInfoItem(
                  icon: Icons.work_outline_rounded,
                  text: 'Вакансия',
                ),
                ResponseInfoItem(
                  icon: Icons.schedule_rounded,
                  text: _formatDate(created),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final year = date.year.toString();

    return '$day.$month.$year';
  }
}