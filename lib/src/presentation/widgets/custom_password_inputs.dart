import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/uikit.dart';

class CustomPasswordInput extends StatefulWidget {
  final TextEditingController _passwordController;
  final String textHint;
  final String? label;
  final ValueChanged<String>? onChanged;

  const CustomPasswordInput({
    super.key,
    required TextEditingController controller,
    required this.textHint,
    this.label,
    this.onChanged,
  }) : _passwordController = controller;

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
          if (widget.label != null) ...[
            Text(
              widget.label!,
              style: CustomStyles.nunitoMedium18.copyWith(
                color: theme.palette.textSecondary,
              ),
              textAlign: .start,
            ),
          ],
          Container(
            decoration: BoxDecoration(
              color: theme.palette.block,
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(width: 1.r, color: theme.palette.border),
            ),
            child: TextField(
              onChanged: widget.onChanged,
              obscureText: _isObscured,
              obscuringCharacter: '*',
              style: CustomStyles.nunitoMedium16.copyWith(
                color: theme.palette.text,
              ),
              controller: widget._passwordController,
              decoration: InputDecoration(
                contentPadding: .symmetric(horizontal: 12.w, vertical: 16.h),
                filled: true,
                isDense: true,
                fillColor: theme.palette.block,
                hintText: widget.textHint,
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
        ],
      ),
    );
  }
}
