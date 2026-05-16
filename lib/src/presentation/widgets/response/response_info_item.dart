import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/uikit.dart';

class ResponseInfoItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const ResponseInfoItem({
    super.key,
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final theme = CustomTheme.of(context);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 16.r,
          color: theme.palette.text.withAlpha(130),
        ),
        SizedBox(width: 5.w),
        Text(
          text,
          style: CustomStyles.nunitoMedium14.copyWith(
            color: theme.palette.text.withAlpha(130),
            fontSize: 12.sp,
          ),
        ),
      ],
    );
  }
}