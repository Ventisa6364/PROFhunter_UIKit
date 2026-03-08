import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/uikit.dart';

class CustomPasswordInput extends StatefulWidget {
  final TextEditingController passwordController;
  final String label;

  const CustomPasswordInput({
    required this.passwordController,
    super.key,
    required this.label,
  });

  @override
  State<CustomPasswordInput> createState() => _CustomPasswordInputState();
}

class _CustomPasswordInputState extends State<CustomPasswordInput> {
  var _isObscured = true;

  void _switchObscure() {
    setState(() {
      _isObscured = !_isObscured;
    });
  }

  @override
  Widget build(BuildContext context) {
    var theme = CustomTheme.of(context);
    return Center(
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text(
            widget.label,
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
                obscureText: _isObscured,
                obscuringCharacter: '*',
                style: CustomStyles.nunitoRegular12.copyWith(
                  color: theme.palette.text,
                ),
                controller: widget.passwordController,
                decoration: InputDecoration(
                  contentPadding: .symmetric(horizontal: 12.w, vertical: 16.h),
                  filled: true,
                  isDense: true,
                  fillColor: theme.palette.block,
                  hintText: 'password',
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
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isObscured ? Icons.visibility_off : Icons.visibility,
                    ),
                    onPressed: _switchObscure,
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
