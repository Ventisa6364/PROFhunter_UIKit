import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/uikit.dart';

class CustomAppBarWidget extends StatelessWidget
    implements PreferredSizeWidget {
  final String title;
  final String? subtitle;
  final IconData? iconBtn;
  final Function()? onPressed;

  const CustomAppBarWidget({
    super.key,
    required this.title,
    this.subtitle,
    this.iconBtn,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    var theme = CustomTheme.of(context);
    return PreferredSize(
      preferredSize: preferredSize,
      child: Container(
        color: theme.palette.block,
        child: SafeArea(
          child: SizedBox(
            height: preferredSize.height,
            child: Stack(
              alignment: .center,
              children: [
                Positioned(
                  left: 12.w ,
                  top: (subtitle != null) ? 24.h : 12.h,
                  child: GestureDetector(
                    onTap: onPressed,
                    child: Icon(iconBtn, color: theme.palette.icon, size: 32.sp),
                  ),
                ),
                ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: MediaQuery.of(context).size.width * 0.72,
                  ),
                  child: Column(
                    mainAxisSize: .min,
                    crossAxisAlignment: .start,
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
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(subtitle != null ? 72.h : 56.h);
}
