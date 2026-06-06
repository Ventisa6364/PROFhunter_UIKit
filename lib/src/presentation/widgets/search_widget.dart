import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/uikit.dart';

class SearchWidget extends StatelessWidget {
  final TextEditingController searchNameController;
  final TextEditingController searchRegionController;
  final ValueChanged<String>? onChangedName;
  final ValueChanged<String>? onChangedCity;

  const SearchWidget({
    super.key,
    required this.onChangedName,
    required this.onChangedCity,
    required this.searchNameController,
    required this.searchRegionController,
  });

  @override
  Widget build(BuildContext context) {
    var theme = CustomTheme.of(context);

    return Padding(
      padding: .fromLTRB(16.w, 8.h, 16.w, 12.h),
      child: Container(
        height: 48.h,
        decoration: BoxDecoration(
          color: theme.palette.block,
          borderRadius: .circular(10.r),
          border: Border.all(
            color: theme.palette.border,
            width: 1.w,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: searchNameController,
                onChanged: onChangedName,
                style: CustomStyles.nunitoMedium16.copyWith(color: theme.palette.text),
                decoration: InputDecoration(
                  hintText: 'Название',
                  hintStyle: CustomStyles.nunitoLight16.copyWith(
                    color: theme.palette.border,
                  ),
                  border: .none,
                  contentPadding: .symmetric(horizontal: 12.w),
                ),
              ),
            ),

            Container(
              width: 2.w,
              height: 48.h,
              color: theme.palette.border,
            ),

            Expanded(
              child: TextField(
                controller: searchRegionController,
                onChanged: onChangedCity,
                style: CustomStyles.nunitoMedium16.copyWith(color: theme.palette.text),
                decoration: InputDecoration(
                  hintText: 'Регион',
                  hintStyle: CustomStyles.nunitoLight16.copyWith(
                    color: theme.palette.border,
                  ),
                  border: .none,
                  contentPadding: .symmetric(horizontal: 12.w),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
