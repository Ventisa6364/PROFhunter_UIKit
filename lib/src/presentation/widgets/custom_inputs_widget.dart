import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/uikit.dart';

enum _InputType { text, email }

class CustomTextInput extends StatefulWidget {
  final TextEditingController _controller;
  final String textHint;
  final String? label;
  final ValueChanged<String>? onChanged;
  final TextInputType keyboardType;
  final _InputType type;

  const CustomTextInput.text({
    super.key,
    required TextEditingController controller,
    required this.textHint,
    this.label,
    this.onChanged,
  }) : _controller = controller,
       keyboardType = TextInputType.text,
       type = _InputType.text;

  const CustomTextInput.email({
    super.key,
    required TextEditingController controller,
    required this.textHint,
    this.label,
    this.onChanged,
  }) : _controller = controller,
       keyboardType = TextInputType.emailAddress,
       type = _InputType.email;

  @override
  State<CustomTextInput> createState() => _CustomTextInputState();
}

class _CustomTextInputState extends State<CustomTextInput> {
  String? errorText;

  void _validate(String? value) {
    String? nextError;

    if (value == null || value.trim().isEmpty) {
      nextError = 'Поле не должно быть пустым';
    } else {
      switch (widget.type) {
        case _InputType.email:
          if (!RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(value)) {
            nextError = 'Неверный формат email';
          }
          break;

        case _InputType.text:
          if (value.length < 2) {
            nextError = 'Минимум 2 символа';
          }
          break;
      }
    }

    if (errorText != nextError) {
      setState(() {
        errorText = nextError;
      });
    }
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
              borderRadius: .circular(10.r),
              border: .all(width: 1.r, color: theme.palette.border),
            ),
            child: TextFormField(
              keyboardType: widget.keyboardType,
              onChanged: (value) {
                _validate(value);
                widget.onChanged?.call(value);
              },
              style: CustomStyles.nunitoMedium16.copyWith(
                color: theme.palette.text,
              ),
              controller: widget._controller,
              autovalidateMode: .onUserInteraction,
              decoration: InputDecoration(
                contentPadding: .symmetric(horizontal: 12.w, vertical: 16.h),
                filled: true,
                isDense: true,
                fillColor: theme.palette.block,
                hintText: widget.textHint,
                hintStyle: CustomStyles.nunitoRegular12.copyWith(
                  color: theme.palette.textSecondary,
                ),
                errorStyle: CustomStyles.nunitoMedium16.copyWith(
                  color: theme.palette.error,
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
          if (errorText != null) ...[
            SizedBox(height: 4.h),
            Row(
              spacing: 6.w,
              children: [
                Icon(Icons.error_outline, color: theme.palette.error, size: 16.r),
                Text(
                  errorText!,
                  style: CustomStyles.nunitoMedium14.copyWith(
                    color: theme.palette.error,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
