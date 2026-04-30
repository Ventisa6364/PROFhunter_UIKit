import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/uikit.dart';

class ProfileCard extends StatelessWidget {
  final String title;
  final Widget child;

  const ProfileCard({super.key, required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    var theme = CustomTheme.of(context);

    return Container(
      width: double.infinity,
      padding: .all(18.r),
      decoration: BoxDecoration(
        color: CustomTheme.of(context).palette.block,
        borderRadius: .circular(24.r),
        border: Border.all(color: theme.palette.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: CustomStyles.nunitoMedium22.copyWith(
              color: theme.palette.text,
            ),
          ),
          SizedBox(height: 16.h),
          child,
        ],
      ),
    );
  }
}

class ProfileRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const ProfileRow({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    var theme = CustomTheme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: theme.palette.icon, size: 22.r),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                title,
                style: CustomStyles.nunitoMedium14.copyWith(
                  color: theme.palette.textSecondary,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                value,
                style: CustomStyles.nunitoMedium18.copyWith(
                  color: theme.palette.text,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class SkillChip extends StatelessWidget {
  final String label;

  const SkillChip({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    var theme = CustomTheme.of(context);

    return Container(
      padding: .symmetric(horizontal: 14.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: theme.palette.blue.withAlpha(0x1f),
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Text(
        label,
        style: CustomStyles.nunitoMedium14.copyWith(color: theme.palette.blue),
      ),
    );
  }
}

class EditProfileRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final TextEditingController controller = .new();

  EditProfileRow({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });



  @override
  Widget build(BuildContext context) {
    controller.text = value;

    var theme = CustomTheme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: theme.palette.icon, size: 22.r),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                title,
                style: CustomStyles.nunitoMedium14.copyWith(
                  color: theme.palette.textSecondary,
                ),
              ),
              SizedBox(height: 4.h),
              CustomTextInput.text(controller: controller, textHint: title,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
