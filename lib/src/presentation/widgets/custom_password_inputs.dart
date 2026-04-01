import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:profhunteruikit/uikit.dart';

class CustomPasswordInput extends StatefulWidget {
  final TextEditingController _passwordController;
  final String textHint;
  final String? label;
  final ValueChanged<String>? onChanged;
  final TextEditingController? confirmController;

  const CustomPasswordInput({
    super.key,
    required TextEditingController controller,
    required this.textHint,
    this.label,
    this.onChanged,
    this.confirmController,
  }) : _passwordController = controller;

  @override
  State<CustomPasswordInput> createState() => CustomPasswordInputState();
}

class CustomPasswordInputState extends State<CustomPasswordInput> {
  var _isObscured = true;
  String? errorText;

  void _switchObscure() {
    setState(() {
      _isObscured = !_isObscured;
    });
  }

  String? _getError(String value) {
    if (value.isEmpty) {
      return 'Пожалуйста, введите пароль';
    }
    if (value.length < 8) {
      return 'Минимум 8 символов';
    }
    if (!RegExp(r'\d').hasMatch(value)) {
      return 'Должна быть хотя бы одна цифра';
    }
    if (!RegExp(r'[a-zA-Z]').hasMatch(value)) {
      return 'Должна быть хотя бы одна буква';
    }
    if (widget.confirmController != null &&
        value != widget.confirmController!.text) {
      return 'Пароли должны быть одинаковы';
    }
    return null;
  }

  void _validatePassword(String value) {
    final nextError = _getError(value);

    if (errorText != nextError) {
      setState(() {
        errorText = nextError;
      });
    }
  }

  bool validate() {
    final nextError = _getError(widget._passwordController.text);

    setState(() {
      errorText = nextError;
    });

    return nextError == null;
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
            child: TextFormField(
              onChanged: (value) {
                _validatePassword(value);
                widget.onChanged?.call(value);
              },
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
                    color: theme.palette.icon,
                  ),
                  onPressed: _switchObscure,
                ),
              ),
            ),
          ),
          if (errorText != null) ...[
            SizedBox(height: 4.h),
            Row(
              children: [
                Icon(Icons.error_outline, color: theme.palette.error, size: 16),
                SizedBox(width: 6),
                Text(
                  errorText!,
                  style: CustomStyles.nunitoMedium14.copyWith(
                    color: theme.palette.error,
                  ),
                ),
              ],
            ),
          ]
        ],
      ),
    );
  }
}
