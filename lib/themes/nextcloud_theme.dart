import 'package:flutter/material.dart';

class CustomThemes {
  static ThemeData get nextcloudTheme {
    //1
    return ThemeData(
        //2
        backgroundColor: Colors.blue,
        primaryColor: Colors.purple,
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Montserrat', //3
        buttonTheme: ButtonThemeData(
          // 4
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(18.0)),
          buttonColor: Colors.purpleAccent,
        ));
  }
}
