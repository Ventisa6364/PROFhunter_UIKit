import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:profhunteruikit/uikit.dart';

class CustomAppBarWidget extends StatelessWidget
    implements PreferredSizeWidget {
  final String title;
  final String? subtitle;

  const CustomAppBarWidget({super.key, required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    var theme = CustomTheme.of(context);
    return AppBar(
      scrolledUnderElevation: 0,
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
      title: SizedBox(
  width: double.infinity,
        child: Padding(
          padding: .only(bottom: 12.h),
          child: Column(
            crossAxisAlignment: .end,
            children: [
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: CustomStyles.nunitoBold28.copyWith(
                  color: theme.palette.text,
                ),
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 4),
                Text(
                  subtitle!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: CustomStyles.nunitoMedium16.copyWith(
                    color: theme.palette.text,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  void _getBack() => Get.back();

  @override
  Size get preferredSize => Size.fromHeight(subtitle != null ? 72.h : 56.h);
}
