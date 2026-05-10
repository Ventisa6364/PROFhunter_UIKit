import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/uikit.dart';

class MessageInputWidget extends StatefulWidget {
  final TextEditingController controller;
  final VoidCallback onTap;

  const MessageInputWidget({super.key, required this.controller, required this.onTap});

  @override
  State<MessageInputWidget> createState() => _MessageInputWidgetState();
}

class _MessageInputWidgetState extends State<MessageInputWidget> {
  @override
  Widget build(BuildContext context) {
    var theme = CustomTheme.of(context);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: theme.palette.block,
        borderRadius: .only(topLeft: .circular(20.r), topRight: .circular(20.r)),
        border: .all(color: theme.palette.border, width: 0.5.r),
      ),
      child: Padding(
        padding: MediaQuery.paddingOf(context),
        child: Padding(
          padding: .fromLTRB(12.w, 4.h, 12.w, 4.h),
          child: Row(
            spacing: 8.w,
            children: [
              Expanded(
                child: CustomTextInput.message(
                  controller: widget.controller,
                  textHint: 'Сообщение',
                ),
              ),
              GestureDetector(
                onTap: widget.onTap,
                child: Icon(Icons.send_rounded, size: 32.sp,),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
