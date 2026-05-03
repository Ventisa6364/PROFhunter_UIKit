import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/src/domain/entities/vacancy.dart';
import 'package:profhunteruikit/uikit.dart';
import 'package:get/get.dart';

class VacancyWidget extends StatelessWidget {
  final String name;
  final String salary;
  final String employmentType;
  final String conditions;
  final String duties;
  final String requirements;
  final Widget page;

  const VacancyWidget({
    super.key,
    required this.page,
    required this.name,
    required this.salary,
    required this.employmentType,
    required this.conditions,
    required this.duties,
    required this.requirements,
  });

  @override
  Widget build(BuildContext context) {
    var theme = CustomTheme.of(context);
    return GestureDetector(
      onTap: _getVacancy,
      child: Container(
        padding: .all(16.r),
        decoration: BoxDecoration(
          color: theme.palette.block,
          borderRadius: .circular(28.r),
          border: Border.all(color: theme.palette.border, width: 0.5.r),
        ),
        child: Column(
          spacing: 8.h,
          crossAxisAlignment: .start,
          children: [
            Row(
              spacing: 16.w,
              children: [
                Icon(Icons.work_history_outlined, color: theme.palette.icon),
                Text(
                  'Вакансия',
                  style: CustomStyles.nunitoMedium16.copyWith(
                    color: theme.palette.text,
                  ),
                ),
              ],
            ),
            Divider(height: 1.h, thickness: 1.r, color: theme.palette.border),
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    name,
                    style: CustomStyles.nunitoBold32.copyWith(
                      color: theme.palette.text,
                    ),
                  ),
                ),
                Icon(
                  Icons.keyboard_arrow_right_outlined,
                  color: theme.palette.icon,
                ),
              ],
            ),
            Row(
              spacing: 4.w,
              children: [
                Text(
                  salary,
                  style: CustomStyles.nunitoMedium22.copyWith(
                    color: theme.palette.text,
                  ),
                ),
                Text(
                  '•',
                  style: CustomStyles.nunitoMedium22.copyWith(
                    color: theme.palette.text,
                  ),
                ),
                Expanded(
                  child: Text(
                    employmentType,
                    overflow: TextOverflow.ellipsis,
                    style: CustomStyles.nunitoMedium22.copyWith(
                      color: theme.palette.text,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 4.h),
            _VacancyRow(label: conditions),
            _VacancyRow(label: duties),
            _VacancyRow(label: requirements),
          ],
        ),
      ),
    );
  }

  void _getVacancy() => Get.to(page);
}

class _VacancyRow extends StatelessWidget {
  final String label;

  const _VacancyRow({required this.label});

  @override
  Widget build(BuildContext context) {
    var theme = CustomTheme.of(context);
    return Row(
      spacing: 12.w,
      children: [
        Icon(Icons.circle_rounded, color: theme.palette.icon, size: 12.r),
        Expanded(
          child: Text(
            label,
            style: CustomStyles.nunitoMedium16.copyWith(
              color: theme.palette.text,
            ),
          ),
        ),
      ],
    );
  }
}
