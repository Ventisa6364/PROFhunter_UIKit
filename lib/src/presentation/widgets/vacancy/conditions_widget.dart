import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/uikit.dart';

class ConditionsList extends StatelessWidget {
  final List<String> termsOfEmployment;
  const ConditionsList({super.key, required this.termsOfEmployment});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ConditionRow(
          icon: Icons.schedule_rounded,
          text: termsOfEmployment[0],
        ),
        SizedBox(height: 14),
        ConditionRow(icon: Icons.work_outline_rounded, text: termsOfEmployment[1]),
        SizedBox(height: 14),
        ConditionRow(icon: Icons.coffee_rounded, text: termsOfEmployment[2]),
      ],
    );
  }
}

class ConditionRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const ConditionRow({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    var theme = CustomTheme.of(context);
    return Row(
      children: [
        Icon(icon, color: theme.palette.icon, size: 26.r),
        SizedBox(width: 12.w),
        Expanded(
          child: Text(
            text,
            style: CustomStyles.nunitoMedium16.copyWith(color: theme.palette.text),
          ),
        ),
      ],
    );
  }
}
