import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/uikit.dart';

enum InputType { text, email, message }

class CustomTextInput extends StatefulWidget {
  final TextEditingController _controller;
  final String textHint;
  final String? label;
  final ValueChanged<String>? onChanged;
  final TextInputType keyboardType;
  final InputType type;
  final int? maxLines;
  final bool border;

  const CustomTextInput.text({
    super.key,
    required TextEditingController controller,
    required this.textHint,
    this.label,
    this.onChanged,
  }) : _controller = controller,
       keyboardType = TextInputType.text,
       type = InputType.text,
       maxLines = 1,
        border = true;

  const CustomTextInput.multilineText({
    super.key,
    required TextEditingController controller,
    required this.textHint,
    this.label,
    this.onChanged,
  }) : _controller = controller,
        keyboardType = TextInputType.text,
        type = InputType.text,
        maxLines = null,
        border = true;

  const CustomTextInput.email({
    super.key,
    required TextEditingController controller,
    required this.textHint,
    this.label,
    this.onChanged,
  }) : _controller = controller,
       keyboardType = TextInputType.emailAddress,
       type = InputType.email,
       maxLines = 1,
        border = true;

  const CustomTextInput.message({
    super.key,
    required TextEditingController controller,
    required this.textHint,
    this.label,
    this.onChanged,
  }) : _controller = controller,
        keyboardType = TextInputType.text,
        type = InputType.message,
        maxLines = 1,
        border = false;

  @override
  State<CustomTextInput> createState() => CustomTextInputState();
}

class CustomTextInputState extends State<CustomTextInput> {
  String? errorText;

  void _validate(String? value) {
    String? nextError;

    if (widget.type == InputType.message) {
      return;
    }
    if (value == null || value.trim().isEmpty) {
      nextError = 'Поле не должно быть пустым';
    } else {
      switch (widget.type) {
        case InputType.email:
          if (!RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(value)) {
            nextError = 'Неверный формат email';
          }
          break;

        case InputType.text:
          if (value.length < 2) {
            nextError = 'Минимум 2 символа';
          }
          break;

          case InputType.message:
            nextError = null;
            break;
      }
    }

    if (errorText != nextError) {
      setState(() {
        errorText = nextError;
      });
    }
  }

  bool validate() {
    _validate(widget._controller.text);
    return errorText == null;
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
              border: .all(width: 1.r, color: (widget.border) ? theme.palette.border : Colors.transparent),
            ),
            child: TextFormField(
              minLines: 1,
              maxLines: widget.maxLines,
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
                contentPadding: .symmetric(horizontal: 12.w, vertical: (widget.border) ? 16.h : 10.h),
                // filled: true,
                isDense: true,
                fillColor: (widget.border) ? theme.palette.block : theme.palette.border.withAlpha(0x80),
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
                    color: (widget.border) ? theme.palette.border : Colors.transparent,
                  ),
                  borderRadius: .circular(10.r),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    width: 1.r,
                    color: (widget.border) ? theme.palette.border : Colors.transparent,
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
                Icon(
                  Icons.error_outline,
                  color: theme.palette.error,
                  size: 16.r,
                ),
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
