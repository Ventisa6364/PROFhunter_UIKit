import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/uikit.dart';

class InfoCard extends StatelessWidget {
  final String title;
  final Widget child;

  const InfoCard({super.key, required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    var theme = CustomTheme.of(context);
    return Container(
      width: double.infinity,
      padding: .all(20.r,),
      decoration: BoxDecoration(
        color: theme.palette.block,
        borderRadius: .circular(24.r),
        boxShadow: [
          BoxShadow(
            color: theme.palette.block,
            blurRadius: 14.r,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text(
            title,
            style: CustomStyles.nunitoMedium24.copyWith(
              color: theme.palette.text,
            ),
          ),
          SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}