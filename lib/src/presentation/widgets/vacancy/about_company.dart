import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/src/presentation/theme/extension.dart';
import 'package:profhunteruikit/src/presentation/typography/custom_styles.dart';

class CompanyInfoContent extends StatelessWidget {
  final String address;
  final String orgName;

  const CompanyInfoContent({super.key, required this.address, required this.orgName});

  @override
  Widget build(BuildContext context) {
    var theme = CustomTheme.of(context);
    return Row(
      children: [
        Container(
          width: 60.w,
          height: 60.h,
          decoration: BoxDecoration(
            color: theme.palette.white,
            borderRadius: .circular(16.r),
          ),
          child: Icon(
            Icons.apartment_rounded,
            color: theme.palette.blue,
            size: 30.r,
          ),
        ),
        SizedBox(width: 14.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                orgName,
                style: CustomStyles.nunitoMedium16.copyWith(
                  color: theme.palette.text
                ),
              ),
              SizedBox(height: 6.h),
              Text(
                address,
                style: CustomStyles.nunitoMedium16.copyWith(
                    color: theme.palette.text
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}