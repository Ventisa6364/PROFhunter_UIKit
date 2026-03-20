import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/uikit.dart';

class CustomSelectorWidget extends StatefulWidget {
  final List<String> selectList;
  final String label;
  final ValueChanged<String?> onChanged;
  final double width;
  final String? selectedValue;

  const CustomSelectorWidget({
    super.key,
    required this.selectList,
    required this.label,
    required this.onChanged,
    required this.width,
    required this.selectedValue,
  });

  @override
  State<CustomSelectorWidget> createState() => _CustomSelectorWidgetState();
}

class _CustomSelectorWidgetState extends State<CustomSelectorWidget> {
  @override
  Widget build(BuildContext context) {
    var theme = CustomTheme.of(context);
    return Center(
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text(
            widget.label,
            style: CustomStyles.nunitoMedium18.copyWith(
              color: theme.palette.textSecondary,
            ),
            textAlign: .start,
          ),
          Container(
            decoration: BoxDecoration(
              color: theme.palette.block,
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(width: 1.r, color: theme.palette.border),
            ),
            child: DropdownMenu(
              width: widget.width,
              initialSelection: widget.selectedValue,
              textStyle: CustomStyles.nunitoMedium18.copyWith(
                color: theme.palette.text,
              ),
              dropdownMenuEntries: widget.selectList
                  .map(
                    (value) => DropdownMenuEntry(
                      value: value,
                      label: value,
                      labelWidget: Text(
                        value,
                        style: CustomStyles.nunitoMedium18.copyWith(
                          color: theme.palette.text,
                        ),
                      ),
                    ),
                  )
                  .toList(),
              onSelected: (value) {
                widget.onChanged(value);
              },
              inputDecorationTheme: InputDecorationTheme(
                filled: true,
                fillColor: theme.palette.block,
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    width: 1.r,
                    color: theme.palette.border,
                  ),
                  borderRadius: .circular(10.r),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    width: 1.r,
                    color: theme.palette.border,
                  ),
                  borderRadius: .circular(10.r),
                ),
              ),
              menuStyle: MenuStyle(
                backgroundColor: WidgetStatePropertyAll(
                  theme.palette.background,
                ),
                elevation: WidgetStatePropertyAll(4),
                shape: WidgetStatePropertyAll(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
