import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:profhunteruikit/uikit.dart';

class CustomSelectorWidget extends StatefulWidget {
  final List<String> selectList;
  final String label;
  final ValueChanged<String?>? onChanged;
  final double width;
  final String? selectedValue;
  final String? defaultValue;

  const CustomSelectorWidget({
    super.key,
    required this.selectList,
    required this.label,
    this.onChanged,
    required this.width,
    this.selectedValue,
    this.defaultValue,
  });

  @override
  State<CustomSelectorWidget> createState() => _CustomSelectorWidgetState();
}

class _CustomSelectorWidgetState extends State<CustomSelectorWidget> {
  @override
  Widget build(BuildContext context) {
    var theme = CustomTheme.of(context);

    final initialValue = widget.selectedValue ?? widget.defaultValue;
    final safeInitialValue = widget.selectList.contains(initialValue)
        ? initialValue
        : null;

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
              initialSelection: safeInitialValue,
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
                widget.onChanged?.call(value);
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

class CustomSelectorRegionWidget extends StatefulWidget {
  final ValueChanged<String?>? onChanged;
  final String? defaultValue;

  const CustomSelectorRegionWidget({
    super.key,
    this.onChanged,
    this.defaultValue,
  });

  @override
  State<CustomSelectorRegionWidget> createState() =>
      _CustomSelectorRegionWidgetState();
}

class _CustomSelectorRegionWidgetState
    extends State<CustomSelectorRegionWidget> {
  @override
  Widget build(BuildContext context) {
    return CustomSelectorWidget(
      selectList: [
        "Республика Адыгея (Адыгея)",
        "Республика Башкортостан",
        "Республика Бурятия",
        "Республика Алтай",
        "Республика Дагестан",
        "Республика Ингушетия",
        "Кабардино-Балкарская Республика",
        "Республика Калмыкия",
        "Карачаево-Черкесская Республика",
        "Республика Карелия",
        "Республика Коми",
        "Республика Марий Эл",
        "Республика Мордовия",
        "Республика Саха (Якутия)",
        "Республика Северная Осетия — Алания",
        "Республика Татарстан (Татарстан)",
        "Республика Тыва",
        "Удмуртская Республика",
        "Республика Хакасия",
        "Чеченская Республика",
        "Чувашская Республика — Чувашия",
        "Алтайский край",
        "Краснодарский край",
        "Красноярский край",
        "Приморский край",
        "Ставропольский край",
        "Хабаровский край",
        "Амурская область",
        "Архангельская область",
        "Астраханская область",
        "Белгородская область",
        "Брянская область",
        "Владимирская область",
        "Волгоградская область",
        "Вологодская область",
        "Воронежская область",
        "Ивановская область",
        "Иркутская область",
        "Калининградская область",
        "Калужская область",
        "Камчатский край",
        "Кемеровская область",
        "Кировская область",
        "Костромская область",
        "Курганская область",
        "Курская область",
        "Ленинградская область",
        "Липецкая область",
        "Магаданская область",
        "Московская область",
        "Мурманская область",
        "Нижегородская область",
        "Новгородская область",
        "Новосибирская область",
        "Омская область",
        "Оренбургская область",
        "Орловская область",
        "Пензенская область",
        "Пермский край",
        "Псковская область",
        "Ростовская область",
        "Рязанская область",
        "Самарская область",
        "Саратовская область",
        "Сахалинская область",
        "Свердловская область",
        "Смоленская область",
        "Тамбовская область",
        "Тверская область",
        "Томская область",
        "Тульская область",
        "Тюменская область",
        "Ульяновская область",
        "Челябинская область",
        "Забайкальский край",
        "Ярославская область",
        "г. Москва",
        "Санкт-Петербург",
        "Еврейская автономная область",
        "Ненецкий автономный округ",
        "Ханты-Мансийский автономный округ — Югра",
        "Чукотский автономный округ",
        "Ямало-Ненецкий автономный округ",
      ],
      label: 'Выберите регион',
      onChanged: (value) {
        widget.onChanged?.call(value);
      },
      width: 400.w,
      defaultValue: widget.defaultValue,
    );
  }
}
