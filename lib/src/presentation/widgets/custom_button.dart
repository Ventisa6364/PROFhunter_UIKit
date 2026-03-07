import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/uikit.dart';

abstract class BaseCustomButton extends StatelessWidget {
  final Color backgroundColor;
  final Color? disabledBackgroundColor;
  final Color textColor;
  final TextStyle textStyle;
  final String text;
  final Function()? onPressed;
  final CustomTheme theme;

  const BaseCustomButton({
    super.key,
    required this.onPressed,
    required this.backgroundColor,
    required this.disabledBackgroundColor,
    required this.textColor,
    required this.textStyle,
    required this.text,
    required this.theme,
  });

  @protected
  double get width;

  @protected
  double get height;

  @protected
  EdgeInsetsDirectional get padding;
}

class CustomButton extends BaseCustomButton {
  const CustomButton({
    super.key,
    required super.onPressed,
    required super.backgroundColor,
    required super.disabledBackgroundColor,
    required super.textColor,
    required super.textStyle,
    required super.text,
    required super.theme,
  });

  @override
  double get height => 48.h;

  @override
  EdgeInsetsDirectional get padding => .all(13.r);

  @override
  double get width => 336.w;

  CustomButton.filled({
    super.key,
    required super.onPressed,
    required super.text,
    required super.theme,
  }) : super(
         backgroundColor: theme.palette.button,
         textColor: theme.palette.text,
         textStyle: CustomStyles.nunitoMedium16.copyWith(
           color: theme.palette.text,
         ),
         disabledBackgroundColor: theme.palette.buttonInactive,
       );

  CustomButton.error({
    super.key,
    required super.onPressed,
    required super.text,
    required super.theme,
  }) : super(
         backgroundColor: theme.palette.block,
         textColor: theme.palette.error,
         textStyle: CustomStyles.nunitoMedium16.copyWith(
           color: theme.palette.error,
         ),
         disabledBackgroundColor: null,
       );

  CustomButton.simple({
    super.key,
    required super.onPressed,
    required super.text,
    required super.theme,
  }) : super(
         backgroundColor: theme.palette.block,
         textColor: theme.palette.text,
         textStyle: CustomStyles.nunitoMedium16.copyWith(
           color: theme.palette.text,
         ),
         disabledBackgroundColor: null,
       );

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: .circular(10.r),
            side: BorderSide(
              color: CustomTheme.of(context).palette.border,
              width: 1.r,
            ),
          ),
          backgroundColor: backgroundColor,
          disabledBackgroundColor: disabledBackgroundColor,
        ),
        child: Text(text, style: textStyle),
      ),
    );
  }
}

class CustomIconButton extends StatelessWidget {
  final IconData icon;
  final Function() onTap;

  const CustomIconButton({super.key, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: onTap,
        child: SizedBox.square(
          dimension: 40.r,
          child: ColoredBox(
            color: CustomTheme.of(context).palette.block,
            child: Icon(icon),
          ),
        ),

    );
  }
}
