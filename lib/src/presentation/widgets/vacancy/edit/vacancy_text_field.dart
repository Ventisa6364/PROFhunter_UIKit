import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/uikit.dart';

class VacancyTextField extends StatelessWidget {
  final String label;
  final String? hint;
  final TextEditingController controller;
  final int maxLines;

  const VacancyTextField({
    super.key,
    required this.label,
    required this.controller,
    this.hint,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    final theme = CustomTheme.of(context);

    return Padding(
      padding: EdgeInsets.only(bottom: 14.h),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: theme.palette.block,
          borderRadius: BorderRadius.circular(24.r),
          border: Border.all(
            color: theme.palette.border,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: CustomStyles.nunitoMedium18.copyWith(
                color: theme.palette.text,
              ),
            ),

            SizedBox(height: 10.h),

            _VacancyInput(
              controller: controller,
              hint: hint ?? label,
              maxLines: maxLines,
            ),
          ],
        ),
      ),
    );
  }
}

class _VacancyInput extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final int maxLines;

  const _VacancyInput({
    required this.controller,
    required this.hint,
    required this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    if (maxLines == 1) {
      return CustomTextInput.text(
        controller: controller,
        textHint: hint,
      );
    }

    return CustomTextInput.multilineText(
      controller: controller,
      textHint: hint,
    );
  }
}