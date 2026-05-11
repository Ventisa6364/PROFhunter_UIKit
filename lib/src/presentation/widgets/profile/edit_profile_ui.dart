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
  int? editingIndex;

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
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              Text(
                'Мои навыки',
                style: CustomStyles.nunitoMedium22.copyWith(
                  color: theme.palette.text,
                ),
              ),
              GestureDetector(
                child: Icon(Icons.add),
                onTap: () {
                  setState(() {
                    widget.skills.add('');
                    editingIndex = widget.skills.length - 1;
                  });
                },
              ),
            ],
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
                  isEditing: editingIndex == i,
                  onChanged: (value) {
                    widget.skills[i] = value;
                  },
                  onSubmitted: () {
                    setState(() {
                      if (widget.skills[i].trim().isEmpty) {
                        widget.skills.removeAt(i);
                      }
                      editingIndex = null;
                    });
                  },
                  onTap: () {
                    setState(() {
                      widget.skills.removeAt(i);

                      if (editingIndex == i) {
                        editingIndex = null;
                      } else if (editingIndex != null && editingIndex! > i) {
                        editingIndex = editingIndex! - 1;
                      }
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

class EditSkillChip extends StatefulWidget {
  final Color backgroundColor;
  final Color textColor;
  final String text;
  final Function() onTap;
  final ValueChanged<String>? onChanged;
  final bool isEditing;
  final VoidCallback? onSubmitted;

  const EditSkillChip({
    super.key,
    required this.backgroundColor,
    required this.textColor,
    required this.text,
    required this.onTap,
    this.onChanged,
    this.isEditing = false,
    this.onSubmitted,
  });

  @override
  State<EditSkillChip> createState() => _EditSkillChipState();
}

class _EditSkillChipState extends State<EditSkillChip> {
  late final TextEditingController controller;

  @override
  void initState() {
    super.initState();
    controller = TextEditingController(text: widget.text);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var theme = CustomTheme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: widget.backgroundColor,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(width: 1.r, color: theme.palette.border),
      ),
      child: Padding(
        padding: .fromLTRB(8.w, 8.h, 6.w, 8.h),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 90.w),
          child: Row(
            mainAxisSize: .min,
            children: [
              widget.isEditing
                  ? SizedBox(
                      width: 70.w,
                      child: TextField(
                        controller: controller,
                        autofocus: true,
                        style: CustomStyles.nunitoRegular12.copyWith(
                          color: widget.textColor,
                        ),
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                          hintText: 'Навык',
                        ),
                        onChanged: widget.onChanged,
                        onSubmitted: (_) => widget.onSubmitted?.call(),
                        onEditingComplete: () => widget.onSubmitted?.call(),
                      ),
                    )
                  : Flexible(
                      child: Text(
                        widget.text,
                        style: CustomStyles.nunitoRegular12.copyWith(
                          color: widget.textColor,
                        ),
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
              SizedBox(width: 4.w),
              GestureDetector(
                onTap: widget.onTap,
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

class EditProfileRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String?>? onChangedRegion;
  final String? defaultValue;
  final TextEditingController controller = .new();
  final bool isRegion;

  EditProfileRow({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    this.onChanged,
    this.isRegion = false,
    this.onChangedRegion,
    this.defaultValue,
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
              (!isRegion)
                  ? CustomTextInput.text(
                      controller: controller,
                      textHint: title,
                      onChanged: onChanged,
                    )
                  : CustomSelectorRegionWidget(
                      onChanged: onChangedRegion,
                      defaultValue: defaultValue,
                    ),
            ],
          ),
        ),
      ],
    );
  }
}
