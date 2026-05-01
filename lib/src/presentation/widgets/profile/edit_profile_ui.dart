import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/uikit.dart';

class EditAboutUserCard extends StatefulWidget {
  final String title;
  final String value;
  final ValueChanged<String>? onChanged;

  const EditAboutUserCard({
    super.key,
    required this.title,
    required this.value,
    this.onChanged,
  });

  @override
  State<EditAboutUserCard> createState() => _EditAboutUserCardState();
}

class _EditAboutUserCardState extends State<EditAboutUserCard> {
  late final TextEditingController aboutSomethingController;

  @override
  void initState() {
    super.initState();
    aboutSomethingController = TextEditingController(text: widget.value);
  }

  @override
  void dispose() {
    aboutSomethingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var theme = CustomTheme.of(context);

    return Container(
      width: double.infinity,
      padding: .all(18.r),
      decoration: BoxDecoration(
        color: theme.palette.block,
        borderRadius: .circular(24.r),
        border: Border.all(color: theme.palette.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.title,
            style: CustomStyles.nunitoMedium22.copyWith(
              color: theme.palette.text,
            ),
          ),
          SizedBox(height: 16.h),
          CustomTextInput.multilineText(
            controller: aboutSomethingController,
            textHint: widget.title,
            onChanged: widget.onChanged,
          ),
        ],
      ),
    );
  }
}

class EditSkillsCard extends StatefulWidget {
  final List<String> skills;

  const EditSkillsCard({super.key, required this.skills});

  @override
  State<EditSkillsCard> createState() => _EditSkillsCardState();
}

class _EditSkillsCardState extends State<EditSkillsCard> {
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
            'Мои навыки',
            style: CustomStyles.nunitoMedium22.copyWith(
              color: theme.palette.text,
            ),
          ),
          SizedBox(height: 16.h),
          Wrap(
            spacing: 10.w,
            runSpacing: 10.w,
            children: [
              for (int i = 0; i < widget.skills.length; i++)
                EditSkillChip(
                  backgroundColor: theme.palette.blue.withAlpha(0x1f),
                  textColor: theme.palette.blue,
                  text: widget.skills[i],
                  onTap: () {
                    setState(() {
                      widget.skills.removeAt(i);
                    });
                  },
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class EditProfileRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final ValueChanged<String>? onChanged;
  final TextEditingController controller = .new();

  EditProfileRow({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    this.onChanged,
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
              CustomTextInput.text(
                controller: controller,
                textHint: title,
                onChanged: onChanged,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class EditSkillChip extends StatelessWidget {
  final Color backgroundColor;
  final Color textColor;
  final String text;
  final Function() onTap;

  const EditSkillChip({
    super.key,
    required this.backgroundColor,
    required this.textColor,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    var theme = CustomTheme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(width: 1.r, color: theme.palette.border),
      ),
      child: Padding(
        padding: .fromLTRB(8.w, 8.h, 6.w, 8.h),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 68.w),
          child: Row(
            mainAxisSize: .min,
            children: [
              Flexible(
                child: Text(
                  text,
                  style: CustomStyles.nunitoRegular12.copyWith(
                    color: textColor,
                  ),
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
              SizedBox(width: 4.w),
              GestureDetector(
                onTap: onTap,
                child: Icon(
                  Icons.close,
                  size: 12.sp,
                  color: theme.palette.icon,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
