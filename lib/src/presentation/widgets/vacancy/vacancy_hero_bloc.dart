import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/uikit.dart';

class VacancyHeroBlock extends StatelessWidget {
  final String vacancyName;
  final String textChips1;
  final String textChips2;
  final String textChips3;

  const VacancyHeroBlock({
    super.key,
    required this.vacancyName,
    required this.textChips1,
    required this.textChips2,
    required this.textChips3,
  });

  @override
  Widget build(BuildContext context) {
    var theme = CustomTheme.of(context);

    return Container(
      width: double.infinity,
      padding: .all(20.r),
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
            vacancyName,
            style: CustomStyles.nunitoMedium22.copyWith(
              color: theme.palette.text,
            ),
          ),
          SizedBox(height: 16.h),
          Wrap(
            spacing: 10.w,
            runSpacing: 10.w,
            children: [
              ChipsWidget(
                text: textChips1,
                backgroundColor: theme.palette.block.withAlpha(0x88),
                textColor: theme.palette.text,
              ),
              ChipsWidget(
                text: textChips2,
                backgroundColor: theme.palette.blue,
                textColor: theme.palette.onBlue,
              ),
              ChipsWidget(
                text: textChips3,
                backgroundColor: theme.palette.green,
                textColor: theme.palette.onBlue,
              ),
            ],
          ),
          SizedBox(height: 20.h),
          SizedBox(
            width: double.infinity,
            child: CustomButton.filled(
              onPressed: () {},
              text: 'Откликнуться',
              theme: theme,
              height: 48,
              width: 336,
            ),
          ),
        ],
      ),
    );
  }
}
