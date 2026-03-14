import 'package:flutter/material.dart';

class CustomSelectorWidget extends StatefulWidget {
  final List<String> selectList;
  final String label;
  final ValueChanged<String?> onChanged;

  const CustomSelectorWidget({super.key, required this.selectList, required this.label, required this.onChanged});

  @override
  State<CustomSelectorWidget> createState() => _CustomSelectorWidgetState();
}

class _CustomSelectorWidgetState extends State<CustomSelectorWidget> {
  String? selectedValue;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      decoration: InputDecoration(
        labelText: widget.label,
        border: OutlineInputBorder(),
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
          child: Row(children: [Text(value)]),
        );
      }).toList(),
    );
  }
}
