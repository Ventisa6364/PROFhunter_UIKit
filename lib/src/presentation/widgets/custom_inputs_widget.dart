import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/uikit.dart';

class CustomTextInput extends StatelessWidget {
  final TextEditingController _controller;
  final String textHint;
  final String label;

  const CustomTextInput(
    TextEditingController controller, {
    super.key,
    required this.textHint,
    required this.label,
  }) : _controller = controller;

  @override
  Widget build(BuildContext context) {
    var theme = CustomTheme.of(context);
    return Center(
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text(
            label,
            style: CustomStyles.nunitoMedium14.copyWith(
              color: theme.palette.textSecondary,
            ),
            textAlign: .start,
          ),
          SizedBox.fromSize(
            size: Size(336.w, 48.h),
            child: Container(
              decoration: BoxDecoration(
                color: theme.palette.block,
                borderRadius: BorderRadius.circular(10.r),
                border: Border.all(width: 1.r, color: theme.palette.border),
              ),
              child: TextField(
                style: CustomStyles.nunitoRegular12.copyWith(
                  color: theme.palette.text,
                ),
                controller: _controller,
                decoration: InputDecoration(
                  contentPadding: .symmetric(horizontal: 12.w, vertical: 16.h),
                  filled: true,
                  isDense: true,
                  fillColor: theme.palette.block,
                  hintText: textHint,
                  hintStyle: CustomStyles.nunitoRegular12.copyWith(
                    color: theme.palette.textSecondary,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1.r,
                      color: theme.palette.border,
                    ),
                    borderRadius: .circular(10.r),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 1.r,
                      color: theme.palette.border,
                    ),
                    borderRadius: .circular(10.r),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
