import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomStyles {
  const CustomStyles._();

  static const String _nunitoFamily = "Nunito";
  static const String _package = "prof_hunter";

  static TextStyle get nunitoBold32 =>
      TextStyle(
        fontFamily: _nunitoFamily,
        package: _package,
        fontWeight: .w700,
        fontSize: 32.sp,
      );

  static TextStyle get nunitoBold28 =>
      TextStyle(
        fontFamily: _nunitoFamily,
        package: _package,
        fontWeight: .w700,
        fontSize: 28.sp,
      );


  static TextStyle get nunitoMedium24 =>
      TextStyle(
        fontFamily: _nunitoFamily,
        package: _package,
        fontWeight: .w500,
        fontSize: 24.sp,
      );

  static TextStyle get nunitoMedium22 =>
      TextStyle(
        fontFamily: _nunitoFamily,
        package: _package,
        fontWeight: .w500,
        fontSize: 22.sp,
      );

  static TextStyle get nunitoExtraLight20 =>
      TextStyle(
        fontFamily: _nunitoFamily,
        package: _package,
        fontWeight: .w200,
        fontSize: 20.sp,
      );

  static TextStyle get nunitoMedium18 =>
      TextStyle(
        fontFamily: _nunitoFamily,
        package: _package,
        fontWeight: .w500,
        fontSize: 18.sp,
      );

  static TextStyle get nunitoLight18 =>
      TextStyle(
        fontFamily: _nunitoFamily,
        package: _package,
        fontWeight: .w300,
        fontSize: 18.sp,
      );

  static TextStyle get nunitoMedium16 =>
      TextStyle(
        fontFamily: _nunitoFamily,
        package: _package,
        fontWeight: .w500,
        fontSize: 16.sp,
      );

  static TextStyle get nunitoLight16 =>
      TextStyle(
        fontFamily: _nunitoFamily,
        package: _package,
        fontWeight: .w300,
        fontSize: 16.sp,
      );

  static TextStyle get nunitoMedium14 =>
      TextStyle(
        fontFamily: _nunitoFamily,
        package: _package,
        fontWeight: .w500,
        fontSize: 14.sp,
      );

  static TextStyle get nunitoLight14 =>
      TextStyle(
        fontFamily: _nunitoFamily,
        package: _package,
        fontWeight: .w300,
        fontSize: 14.sp,
      );

  static TextStyle get nunitoRegular12 =>
      TextStyle(
        fontFamily: _nunitoFamily,
        package: _package,
        fontWeight: .w400,
        fontSize: 12.sp,
      );

  static TextStyle get nunitoMedium11 =>
      TextStyle(
        fontFamily: _nunitoFamily,
        package: _package,
        fontWeight: .w500,
        fontSize: 11.sp,
      );
}