import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/uikit.dart';

class EditableListSection extends StatefulWidget {
  final String title;
  final String hint;
  final List<String> items;
  final VoidCallback? onChanged;

  const EditableListSection({
    super.key,
    required this.title,
    required this.items,
    this.hint = 'Добавить пункт',
    this.onChanged,
  });

  @override
  State<EditableListSection> createState() => _EditableListSectionState();
}

class _EditableListSectionState extends State<EditableListSection> {
  final TextEditingController controller = TextEditingController();

  void addItem() {
    final text = controller.text.trim();

    if (text.isEmpty) return;

    setState(() {
      widget.items.add(text);
      controller.clear();
    });

    widget.onChanged?.call();
  }

  void removeItem(int index) {
    setState(() {
      widget.items.removeAt(index);
    });

    widget.onChanged?.call();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = CustomTheme.of(context);

    return Padding(
      padding: EdgeInsets.only(bottom: 14.h),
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.title,
              style: CustomStyles.nunitoMedium18.copyWith(
                color: theme.palette.text,
              ),
            ),

            SizedBox(height: 14.h),

            if (widget.items.isEmpty)
              Padding(
                padding: EdgeInsets.only(bottom: 12.h),
                child: Text(
                  'Пока ничего не добавлено',
                  style: CustomStyles.nunitoMedium16.copyWith(
                    color: theme.palette.text.withAlpha(150),
                  ),
                ),
              )
            else
              Column(
                children: widget.items.asMap().entries.map((entry) {
                  final index = entry.key;
                  final item = entry.value;

                  return _EditableListItem(
                    text: item,
                    onRemove: () => removeItem(index),
                  );
                }).toList(),
              ),

            SizedBox(height: 8.h),

            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: CustomTextInput.text(
                    controller: controller,
                    textHint: widget.hint,
                  ),
                ),

                SizedBox(width: 8.w),

                _AddButton(
                  onPressed: addItem,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _EditableListItem extends StatelessWidget {
  final String text;
  final VoidCallback onRemove;

  const _EditableListItem({
    required this.text,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final theme = CustomTheme.of(context);

    return Container(
      margin: EdgeInsets.only(bottom: 8.h),
      padding: EdgeInsets.symmetric(
        horizontal: 12.w,
        vertical: 10.h,
      ),
      decoration: BoxDecoration(
        color: theme.palette.background,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: theme.palette.border,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 2.h),
            child: Icon(
              Icons.circle,
              size: 6.sp,
              color: theme.palette.blue,
            ),
          ),

          SizedBox(width: 10.w),

          Expanded(
            child: Text(
              text,
              style: CustomStyles.nunitoMedium16.copyWith(
                color: theme.palette.text,
              ),
            ),
          ),

          SizedBox(width: 8.w),

          GestureDetector(
            onTap: onRemove,
            child: Icon(
              Icons.close_rounded,
              size: 20.sp,
              color: theme.palette.icon,
            ),
          ),
        ],
      ),
    );
  }
}

class _AddButton extends StatelessWidget {
  final VoidCallback onPressed;

  const _AddButton({
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final theme = CustomTheme.of(context);

    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 44.r,
        height: 44.r,
        decoration: BoxDecoration(
          color: theme.palette.blue,
          borderRadius: BorderRadius.circular(14.r),
        ),
        child: Icon(
          Icons.add_rounded,
          color: theme.palette.onBlue,
          size: 24.sp,
        ),
      ),
    );
  }
}