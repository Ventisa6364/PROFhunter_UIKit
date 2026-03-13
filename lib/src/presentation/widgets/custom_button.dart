import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/uikit.dart';

abstract class BaseCustomButton extends StatelessWidget {
  final Color backgroundColor;
  final Color? disabledBackgroundColor;
  final TextStyle textStyle;
  final String text;
  final Function()? onPressed;
  final CustomTheme theme;
  final double width;
  final double height;

  const BaseCustomButton({
    super.key,
    required this.onPressed,
    required this.backgroundColor,
    required this.disabledBackgroundColor,
    required this.textStyle,
    required this.text,
    required this.theme,
    required this.width,
    required this.height,
  });

  @protected
  EdgeInsetsDirectional get padding;
}

class CustomButton extends BaseCustomButton {
  const CustomButton({
    super.key,
    required super.onPressed,
    required super.backgroundColor,
    required super.disabledBackgroundColor,
    required super.textStyle,
    required super.text,
    required super.theme,
    required super.width,
    required super.height,
  });

  @override
  EdgeInsetsDirectional get padding => .all(13.r);

  CustomButton.filled({
    super.key,
    required super.onPressed,
    required super.text,
    required super.theme,
    required super.height,
    required super.width,
  }) : super(
         backgroundColor: theme.palette.blue,
         textStyle: CustomStyles.nunitoMedium16.copyWith(
           color: theme.palette.onBlue,
         ),
         disabledBackgroundColor: theme.palette.blue.withAlpha(0x88),
       );

  CustomButton.error({
    super.key,
    required super.onPressed,
    required super.text,
    required super.theme,
    required super.height,
    required super.width,
  }) : super(
         backgroundColor: theme.palette.block,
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
    required super.height,
    required super.width,
  }) : super(
         backgroundColor: theme.palette.block,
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
