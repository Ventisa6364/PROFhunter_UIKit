import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/uikit.dart';

class ContactsCard extends StatelessWidget {
  final String email;
  final String phone;
  final String? textBottomButton;
  final Function()? onPressedBottomButton;

  const ContactsCard({
    super.key,
    required this.email,
    required this.phone,
    this.textBottomButton,
    this.onPressedBottomButton,
  });

  @override
  Widget build(BuildContext context) {
    var theme = CustomTheme.of(context);
    return Container(
      width: double.infinity,
      padding: .fromLTRB(6.w, 4.h, 6.w, 0.h),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Padding(
            padding: .symmetric(horizontal: 12.h),
            child: Text(
              'Контакты',
              style: CustomStyles.nunitoMedium16.copyWith(
                color: theme.palette.text,
              ),
            ),
          ),
          SizedBox(height: 12.h),
          Divider(height: 1.h, thickness: 1.r, color: theme.palette.border),
          _ContactRow(icon: Icons.phone_rounded, text: phone),
          Divider(height: 1.h, thickness: 1.r, color: theme.palette.border),
          _ContactRow(icon: Icons.mail_rounded, text: email),
          SizedBox(height: 18.h),
          if (textBottomButton?.isNotEmpty == true)
            Center(
              child: CustomButton.filled(
                onPressed: onPressedBottomButton,
                text: textBottomButton!,
                theme: theme,
                height: 48.h,
                width: 336.w,
              ),
            ),
        ],
      ),
    );
  }
}

class _ContactRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _ContactRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    var theme = CustomTheme.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
      child: Row(
        children: [
          Icon(icon, size: 24.r, color: theme.palette.icon),
          SizedBox(width: 14.w),
          Expanded(
            child: Text(
              text,
              style: CustomStyles.nunitoMedium16.copyWith(
                color: theme.palette.text,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
