import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/uikit.dart';

class VacancyLoaderWidget extends StatelessWidget {
  const VacancyLoaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var theme = CustomTheme.of(context);

    return Container(
      width: double.infinity,
      padding: .all(16.r),
      margin: .only(bottom: 12.h),
      decoration: BoxDecoration(
        color: theme.palette.block,
        borderRadius: .circular(20.r),
        border: .all(color: theme.palette.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(width: 120.w, height: 14.h, color: theme.palette.border),
          SizedBox(height: 12.h),
          Container(width: 220.w, height: 24.h, color: theme.palette.border),
          SizedBox(height: 12.h),
          Container(width: 160.w, height: 18.h, color: theme.palette.border),
        ],
      ),
    );
  }
}
