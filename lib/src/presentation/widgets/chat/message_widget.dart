import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:profhunteruikit/src/presentation/theme/extension.dart';
import 'package:profhunteruikit/src/presentation/typography/custom_styles.dart';

class MessageWidget extends StatefulWidget {
  final bool isMine;
  final String textMessage;
  final DateTime created;

  const MessageWidget({
    super.key,
    required this.isMine,
    required this.textMessage,
    required this.created,
  });

  @override
  State<MessageWidget> createState() => _MessageWidgetState();
}

class _MessageWidgetState extends State<MessageWidget> {
  @override
  Widget build(BuildContext context) {
    var theme = CustomTheme.of(context);
    if (widget.isMine) {
      return Row(
        mainAxisAlignment: .spaceBetween,
        children: [
          SizedBox.square(dimension: 0.r),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.75),
            child: Container(
              padding: .symmetric(horizontal: 12.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: theme.palette.blue,
                borderRadius: .circular(20.r),
                border: .all(color: theme.palette.border, width: 0.5.r),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    widget.textMessage,
                    style: CustomStyles.nunitoMedium16.copyWith(
                      color: theme.palette.onBlue,
                    ),
                    softWrap: true,
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    '${widget.created.hour}:${widget.created.minute.toString().padLeft(2, '0')}',
                    style: CustomStyles.nunitoMedium11.copyWith(
                      color: theme.palette.onBlue,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    }

    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.75),
          child: Container(
            padding: .symmetric(horizontal: 12.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: theme.palette.block,
              borderRadius: .circular(20.r),
              border: .all(color: theme.palette.border, width: 0.5.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  widget.textMessage,
                  style: CustomStyles.nunitoMedium16.copyWith(
                    color: theme.palette.text,
                  ),
                  softWrap: true,
                ),
                SizedBox(height: 2.h),
                Text(
                  '${widget.created.hour}:${widget.created.minute.toString().padLeft(2, '0')}',
                  style: CustomStyles.nunitoMedium11.copyWith(
                    color: theme.palette.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox.square(dimension: 0.r),
      ],
    );
  }
}
