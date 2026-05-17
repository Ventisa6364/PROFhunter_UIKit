import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/src/presentation/theme/extension.dart';
import 'package:profhunteruikit/src/presentation/typography/custom_styles.dart';

class ChatWidget extends StatelessWidget {
  final String companionName;
  final String lastMessage;
  final String vacancyName;
  final VoidCallback onTap;

  const ChatWidget({
    super.key,
    required this.companionName,
    required this.lastMessage,
    required this.vacancyName,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = CustomTheme.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: theme.palette.block,
          borderRadius: BorderRadius.circular(24.r),
          border: Border.all(
            color: theme.palette.border,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _ChatAvatar(
              name: companionName,
            ),

            SizedBox(width: 12.w),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _ChatHeader(
                    companionName: companionName,
                    vacancyName: vacancyName,
                  ),

                  SizedBox(height: 8.h),

                  Text(
                    lastMessage.isEmpty ? 'Пока нет сообщений' : lastMessage,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: CustomStyles.nunitoMedium16.copyWith(
                      color: theme.palette.textSecondary.withAlpha(0xe0),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(width: 8.w),

            Icon(
              Icons.chevron_right_rounded,
              size: 24.sp,
              color: theme.palette.icon,
            ),
          ],
        ),
      ),
    );
  }
}

class _ChatHeader extends StatelessWidget {
  final String companionName;
  final String vacancyName;

  const _ChatHeader({
    required this.companionName,
    required this.vacancyName,
  });

  @override
  Widget build(BuildContext context) {
    final theme = CustomTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          companionName,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: CustomStyles.nunitoMedium18.copyWith(
            color: theme.palette.text,
          ),
        ),

        SizedBox(height: 4.h),

        Container(
          padding: EdgeInsets.symmetric(
            horizontal: 10.w,
            vertical: 5.h,
          ),
          decoration: BoxDecoration(
            color: theme.palette.blue.withAlpha(0x1f),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Text(
            vacancyName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: CustomStyles.nunitoMedium14.copyWith(
              color: theme.palette.blue,
            ),
          ),
        ),
      ],
    );
  }
}

class _ChatAvatar extends StatelessWidget {
  final String name;

  const _ChatAvatar({
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    final theme = CustomTheme.of(context);

    final firstLetter = name.trim().isNotEmpty
        ? name.trim()[0].toUpperCase()
        : '?';

    return Container(
      width: 48.r,
      height: 48.r,
      decoration: BoxDecoration(
        color: theme.palette.blue.withAlpha(0x1f),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Center(
        child: Text(
          firstLetter,
          style: CustomStyles.nunitoMedium22.copyWith(
            color: theme.palette.blue,
          ),
        ),
      ),
    );
  }
}