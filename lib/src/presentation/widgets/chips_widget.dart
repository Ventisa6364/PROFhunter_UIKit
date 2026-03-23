import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/uikit.dart';

class ChipsWidget extends StatelessWidget {
  final Color backgroundColor;
  final Color textColor;
  final String text;

  const ChipsWidget({
    super.key,
    required this.backgroundColor,
    required this.textColor,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    var theme = CustomTheme.of(context);
    return Container(
      // width: 100.w,
      // height: 40.h,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(width: 1.r, color: theme.palette.border),
      ),
      child: Padding(
          padding: .symmetric(horizontal: 20.w, vertical: 8.h),
          child: Text(
            text,
            style: CustomStyles.nunitoMedium18.copyWith(color: textColor),
          ),
        ),
    );
  }
}
