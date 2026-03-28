import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:profhunteruikit/uikit.dart';

class CustomAppBarWidget extends StatelessWidget {
  final Widget title;

  const CustomAppBarWidget({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    var theme = CustomTheme.of(context);
    return AppBar(
      backgroundColor: theme.palette.block,
      toolbarHeight: 72.h,
      titleSpacing: 24.w,
      leading: GestureDetector(
        onTap: _getBack,
        child: Icon(
          Icons.arrow_back_rounded,
          color: theme.palette.icon,
          size: 32.sp,
        ),
      ),
      title: Padding(
        padding: .only(bottom: 12.h),
        child: title,
      ),
    );
  }

  void _getBack() => Get.back();
}
