import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/uikit.dart';

class BulletList extends StatelessWidget {
  final List<String> items;

  const BulletList({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    var theme = CustomTheme.of(context);
    return Column(
      children: items
          .map(
            (item) => Padding(
              padding: .only(bottom: 12.h),
              child: Row(
                crossAxisAlignment: .start,
                children: [
                  Padding(
                    padding: .only(top: 10.h),
                    child: CircleAvatar(
                      radius: 3,
                      backgroundColor: theme.palette.icon,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Text(
                      item,
                      style: CustomStyles.nunitoMedium16.copyWith(
                        color: theme.palette.text,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}
