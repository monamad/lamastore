import 'package:flutter/material.dart';
import 'package:lamastore/core/constants.dart';

class AppTextStyles {
  // Text style naming convention: text[Size][Weight][Color]
  // Size 16 styles
  static const TextStyle text16RegularBlack = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: Colors.black,
  );
  static const TextStyle text14boldBlack = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: Colors.black,
  );
  static const TextStyle text16RegularMainColor = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.normal,
    color: Color(Constants.mainColor),
  );

  // Size 22 styles
  static const TextStyle text22BoldBlack = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: Colors.black,
  );

  // Size 24 styles
  static const TextStyle text24BoldBlack = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: Colors.black,
  );

  // Size 45 styles
  static const TextStyle text45RegularGrey = TextStyle(
    fontSize: 45,
    fontWeight: FontWeight.normal,
    color: Colors.grey,
  );
  static const TextStyle text45RegularMainColor = TextStyle(
    fontSize: 45,
    fontWeight: FontWeight.normal,
    color: Color(Constants.mainColor),
  );
}
