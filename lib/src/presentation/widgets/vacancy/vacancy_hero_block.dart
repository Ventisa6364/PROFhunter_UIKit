import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/uikit.dart';

class VacancyHeroBlock extends StatelessWidget {
  final String vacancyName;
  final String textChipsSalary;
  final String textChipsEmploymentType;
  final String textChipsPlace;
  final bool isCandidate;
  final bool isResponded;
  final VoidCallback onTap;

  const VacancyHeroBlock({
    super.key,
    required this.vacancyName,
    required this.textChipsSalary,
    required this.textChipsEmploymentType,
    required this.textChipsPlace,
    this.isCandidate = true,
    required this.onTap,
    required this.isResponded,
  });

  @override
  Widget build(BuildContext context) {
    var theme = CustomTheme.of(context);

    return Container(
      width: double.infinity,
      padding: .all(20.r),
      decoration: BoxDecoration(
        color: theme.palette.block,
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
                text: textChipsSalary,
                backgroundColor: theme.palette.block.withAlpha(0x88),
                textColor: theme.palette.text,
              ),
              ChipsWidget(
                text: textChipsEmploymentType,
                backgroundColor: theme.palette.blue,
                textColor: theme.palette.onBlue,
              ),
              ChipsWidget(
                text: textChipsPlace,
                backgroundColor: theme.palette.green2,
                textColor: theme.palette.onBlue,
              ),
            ],
          ),
          if (isCandidate) SizedBox(height: 20.h),
          if (isCandidate)
            Align(
              alignment: Alignment.center,
              child: isResponded
                  ? CustomButton.filled(
                      onPressed: onTap,
                      text: 'Откликнуться',
                      theme: theme,
                      height: 48.h,
                      width: 336.w,
                    )
                  : CustomButton.simple(
                      onPressed: onTap,
                      text: 'Отклик отправлен',
                      theme: theme,
                      height: 48.h,
                      width: 336.w,
                    ),
            ),
        ],
      ),
    );
  }
}
