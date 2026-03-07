import 'package:flutter/material.dart';

abstract class Palette {
  abstract final Color text;
  abstract final Color hint;
  abstract final Color block;
  abstract final Color error;
  abstract final Color background;
  abstract final Color button;
  abstract final Color buttonInactive;
  abstract final Color border;
}

class DarkPalette extends Palette {
  @override
  // TODO: implement block
  Color get block => .new(0xff1F1F1F);

  @override
  // TODO: implement error
  Color get error => .new(0xffF0524F);

  @override
  // TODO: implement text
  Color get text => .new(0xffFFFFFF);

  @override
  // TODO: implement hintText
  Color get hint => .new(0xffBDBDBD);

  @override
  // TODO: implement background
  Color get background => .new(0xff121212);

  @override
  // TODO: implement button
  Color get button => .new(0xff4DA6FF);

  @override
  // TODO: implement buttonInactive
  Color get buttonInactive => .new(0xff222e3e);

  @override
  // TODO: implement border
  Color get border => .new(0xff1F1F1F);
}

class LightPalette extends Palette {
  @override
  // TODO: implement block
  Color get block => .new(0xFAFAFA);

  @override
  // TODO: implement error
  Color get error => .new(0xffF44336);

  @override
  // TODO: implement text
  Color get text => .new(0xff121212);

  @override
  // TODO: implement hint
  Color get hint => .new(0xff333333);

  @override
  // TODO: implement background
  Color get background => .new(0xffFFFFFF);

  @override
  // TODO: implement button
  Color get button => .new(0x007AFF);

  @override
  // TODO: implement buttonInactive
  Color get buttonInactive => .new(0xff222e3e);

  @override
  // TODO: implement border
  Color get border => .new(0xFAFAFA);
}