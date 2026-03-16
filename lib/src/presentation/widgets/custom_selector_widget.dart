import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/uikit.dart';

class CustomSelectorWidget extends StatefulWidget {
  final List<String> selectList;
  final String label;
  final ValueChanged<String?> onChanged;

  const CustomSelectorWidget({
    super.key,
    required this.selectList,
    required this.label,
    required this.onChanged,
  });

  @override
  State<CustomSelectorWidget> createState() => _CustomSelectorWidgetState();
}

class _CustomSelectorWidgetState extends State<CustomSelectorWidget> {
  String? selectedValue;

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
            child: DropdownButtonFormField<String>(
              borderRadius: BorderRadius.circular(16),
              decoration: InputDecoration(
                hintText: widget.label,
                hintStyle: CustomStyles.nunitoRegular12.copyWith(
                  color: theme.palette.textSecondary,
                ),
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
              onChanged: (newValue) {
                setState(() {
                  selectedValue = newValue;
                });
                widget.onChanged(newValue);
              },
              items: widget.selectList.map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Row(
                    children: [
                      Text(
                        value,
                        style: CustomStyles.nunitoMedium18.copyWith(
                          color: theme.palette.textSecondary,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
