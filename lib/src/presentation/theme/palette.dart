import 'package:flutter/material.dart';

abstract class Palette {
  abstract final Color accent;
  abstract final Color background;
  abstract final Color block;
  abstract final Color blue;
  abstract final Color border;
  abstract final Color error;
  abstract final Color green;
  abstract final Color green2;
  abstract final Color icon;
  abstract final Color onBlue;
  abstract final Color orange;
  abstract final Color purple;
  abstract final Color lightGreen;
  abstract final Color text;
  abstract final Color textSecondary;
  abstract final Color white;
  abstract final Color yellow;
}

class DarkPalette extends Palette {
  @override
  //accent
  Color get accent => .new(0xff4da6ff);

  @override
  //background
  Color get background => .new(0xff121212);

  @override
  //block
  Color get block => .new(0xff1f1f1f);

  @override
  //blue
  Color get blue => .new(0xff006eeb);

  @override
  //border
  Color get border => .new(0xff757575);

  @override
  //error
  Color get error => .new(0xfff0524f);

  @override
  //green
  Color get green => .new(0xff00d14a);

  @override
  //green2
  Color get green2 => .new(0xff00a838);

  @override
  //icon
  Color get icon => .new(0xffbfbfbf);

  @override
  //lightGreen
  Color get lightGreen => .new(0xff66bb6a);

  @override
  //purple
  Color get purple => .new(0xffba68c8);

  @override
  //text
  Color get text => .new(0xffe0e0e0);

  @override
  //textSecondary
  Color get textSecondary => .new(0xffbdbdbd);

  @override
  //white
  Color get white => .new(0xffffffff);

  @override
  //yellow
  Color get yellow => .new(0xffffee58);

  @override
  //orange
  Color get orange => .new(0xffffb74c);

  @override
  // TODO: implement onBlue
  Color get onBlue => .new(0xffFDFBF7);
}

class LightPalette extends Palette {
  @override
  //accent
  Color get accent => .new(0xff1976d2);

  @override
  //background
  Color get background => .new(0xfff7f9fc);

  @override
  //block
  Color get block => .new(0xffffffff);

  @override
  //blue
  Color get blue => .new(0xff1565c0);

  @override
  //border
  Color get border => .new(0xffd0d7de);

  @override
  //error
  Color get error => .new(0xffd32f2f);

  @override
  //green
  Color get green => .new(0xff2e7d32);

  @override
  //green2
  Color get green2 => .new(0xff388e3c);

  @override
  //icon
  Color get icon => .new(0xff6b7280);

  @override
  //lightGreen
  Color get lightGreen => .new(0xff81c784);

  @override
  //purple
  Color get purple => .new(0xff8e24aa);

  @override
  //text
  Color get text => .new(0xff1f2937);

  @override
  //textSecondary
  Color get textSecondary => .new(0xff6b7280);

  @override
  //white
  Color get white => .new(0xffffffff);

  @override
  //yellow
  Color get yellow => .new(0xfffdd835);

  @override
  //orange
  Color get orange => .new(0xfffb8c00);

  @override
  //onBlue
  Color get onBlue => .new(0xffFDFBF7);
}