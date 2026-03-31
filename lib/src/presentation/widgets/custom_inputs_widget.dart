import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/uikit.dart';

enum _InputType { text, email }

class CustomTextInput extends StatelessWidget {
  final TextEditingController _controller;
  final String textHint;
  final String? label;
  final ValueChanged<String>? onChanged;
  final TextInputType keyboardType;
  final _InputType _type;

  const CustomTextInput.text({
    super.key,
    required TextEditingController controller,
    required this.textHint,
    this.label,
    this.onChanged,
  }) : _controller = controller,
       keyboardType = TextInputType.text,
       _type = _InputType.text;

  const CustomTextInput.email({
    super.key,
    required TextEditingController controller,
    required this.textHint,
    this.label,
    this.onChanged,
  }) : _controller = controller,
       keyboardType = TextInputType.emailAddress,
       _type = _InputType.email;

  String? _validate(String? value) {
    if (value == null || value.isEmpty) {
      return 'Поле не должно быть пустым';
    }

    switch (_type) {
      case _InputType.email:
        if (!RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(value)) {
          return 'Неверный формат email';
        }
        break;

      case _InputType.text:
        if (value.length < 2) {
          return 'Минимум 2 символа';
        }
        break;
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    var theme = CustomTheme.of(context);
    return Center(
      child: Column(
        crossAxisAlignment: .start,
        children: [
          if (label != null) ...[
            Text(
              label!,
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
              keyboardType: keyboardType,
              onChanged: onChanged,
              style: CustomStyles.nunitoMedium16.copyWith(
                color: theme.palette.text,
              ),
              controller: _controller,
              validator: _validate,
              autovalidateMode: .onUserInteraction,
              decoration: InputDecoration(
                contentPadding: .symmetric(horizontal: 12.w, vertical: 16.h),
                filled: true,
                isDense: true,
                fillColor: theme.palette.block,
                hintText: textHint,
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
        ],
      ),
    );
  }
}
