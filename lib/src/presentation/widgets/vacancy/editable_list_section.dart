import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/uikit.dart';

class EditableListSection extends StatefulWidget {
  final String title;
  final List<String> items;
  final VoidCallback? onChanged;

  const EditableListSection({
    super.key,
    required this.title,
    required this.items,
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
      widget.onChanged?.call;
    });
  }

  void removeItem(int index) {
    setState(() {
      widget.items.removeAt(index);
      widget.onChanged?.call;
    });

  }

  @override
  Widget build(BuildContext context) {
    var theme = CustomTheme.of(context);

    return Card(
      color: theme.palette.block,
      margin: .only(bottom: 20.h),
      child: Padding(
        padding: .all(20.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.title,
              style: CustomStyles.nunitoMedium18.copyWith(
                color: theme.palette.text,
              ),
            ),

            SizedBox(height: 16.h),

            ...widget.items.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;

              return Row(
                children: [
                  Text(
                    '• ',
                    style: CustomStyles.nunitoMedium18.copyWith(
                      color: theme.palette.text,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      item,
                      style: CustomStyles.nunitoMedium18.copyWith(
                        color: theme.palette.text,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      Icons.close,
                      color: theme.palette.icon,
                      size: 24.sp,
                    ),
                    onPressed: () => removeItem(index),
                  ),
                ],
              );
            }),

            Row(
              children: [
                Expanded(
                  child: CustomTextInput.text(
                    controller: controller,
                    textHint: 'Добавить пункт',
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.add, color: theme.palette.icon, size: 24.sp),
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
