import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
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
    var theme = CustomTheme.of(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(color: theme.palette.block),
        child: Column(
          mainAxisAlignment: .start,
          crossAxisAlignment: .start,
          children: [
            Divider(height: 1.h, thickness: 1.r, color: theme.palette.border),
            Padding(
              padding: .symmetric(vertical: 6.h, horizontal: 12.w),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: MediaQuery.of(context).size.width,
                ),
                child: Column(
                  mainAxisAlignment: .start,
                  crossAxisAlignment: .start,
                  spacing: 4.h,
                  children: [
                    Text(
                      '${companionName.toUpperCase()} / $vacancyName',
                      overflow: TextOverflow.ellipsis,
                      style: CustomStyles.nunitoMedium22.copyWith(
                        color: theme.palette.text,
                      ),
                    ),
                    Text(
                      lastMessage,
                      style: CustomStyles.nunitoMedium16.copyWith(
                        color: theme.palette.textSecondary.withAlpha(0xe0),
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    // Chip(label: Text(vacancyName)),
                  ],
                ),
              ),
            ),
            Divider(height: 1.h, thickness: 1.r, color: theme.palette.border),
          ],
        ),
      ),
    );
  }
}
