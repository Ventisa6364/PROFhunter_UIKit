import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/uikit.dart';

class VacancyTextField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final int maxLines;

  const VacancyTextField({
    super.key,
    required this.label,
    required this.controller,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    var theme = CustomTheme.of(context);
    return Padding(
      padding: .only(bottom: 12.h),
      child: Card(
        color: theme.palette.block,
        child: Padding(
          padding: .all(12.r),
          child: SizedBox(
            width: 336.w,
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  label,
                  style: CustomStyles.nunitoMedium18.copyWith(
                    color: theme.palette.text,
                  ),
                ),
                SizedBox(height: 4.h),
                _TextField(
                  maxLines: maxLines,
                  controller: controller,
                  label: label,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TextField extends StatelessWidget {
  final int maxLines;
  final TextEditingController controller;
  final String label;

  const _TextField({
    required this.maxLines,
    required this.controller,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    if (maxLines == 1) {
      return CustomTextInput.text(controller: controller, textHint: label);
    } else {
      return CustomTextInput.multilineText(
        controller: controller,
        textHint: label,
      );
    }
  }
}
