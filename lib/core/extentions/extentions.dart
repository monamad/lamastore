import 'package:flutter/material.dart';

extension ScreenWidth on BuildContext {
  double get mediaQuerySize => MediaQuery.of(this).size.width;
}
