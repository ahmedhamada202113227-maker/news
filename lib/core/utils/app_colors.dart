import 'package:flutter/material.dart';

abstract class AppColorsTheme {
  Color get transparent;
  Color get mainColor;
  Color get background;
  Color get mainTxt;
  Color get secTxt;
  Color get inputs;
  Color get disable;
  Color get error;
  Color get stroke;
  Color get withe;
  Color get black;
  Brightness get brightness;
}

class LightColors extends AppColorsTheme {
  @override
  Brightness get brightness => Brightness.light;

  @override
  Color get mainColor => const Color(0xffFFFFFF); // Main color

  @override
  Color get disable => const Color(0xffA0A0A0); // disable primary

  @override
  Color get mainTxt => const Color(0xff171717); // main text

  @override
  Color get secTxt => const Color(0xffFFFFFF); // Sec text

  @override
  Color get error => const Color(0xffFF3232); // Red

  @override
  Color get stroke => const Color(0xff171717); // borders

  @override
  Color get background => const Color(0xffFFFFFF); // Background

  @override
  Color get inputs => const Color(0xffFFFFFF);

  @override
  Color get black => Colors.black;

  @override
  Color get withe => Colors.white;

  @override
  Color get transparent => Colors.transparent;
}

class DarkColors extends AppColorsTheme {
  @override
  Brightness get brightness => Brightness.dark;

  @override
  Color get mainColor => const Color(0xff171717); // Main color

  @override
  Color get disable => const Color(0xffA0A0A0); // disable

  @override
  Color get mainTxt => const Color(0xffFFFFFF); // main text

  @override
  Color get secTxt => const Color(0xff171717); // sec text

  @override
  Color get error => const Color(0xffFF3232); // Red

  @override
  Color get stroke => const Color(0xffFFFFFF); // borders

  @override
  Color get background => const Color(0xff171717); // Background

  @override
  Color get inputs => const Color(0xff171717);

  @override
  Color get black => Colors.black;

  @override
  Color get withe => Colors.white;

  @override
  Color get transparent => Colors.transparent;
}
