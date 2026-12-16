import 'package:evently_app/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class AppTheme {

  AppColors appColors ;
  AppTheme(this.appColors) ;


  ThemeData get theme => ThemeData(

    colorScheme: ColorScheme(
        brightness: appColors.brightness ,
        primary: appColors.mainColor,
        onPrimary: appColors.inputColor,
        secondary: appColors.mainTextColor,
        onSecondary: appColors.inputColor,
        error: appColors.errorColor,
        onError: appColors.inputColor,
        surface: appColors.strokeColor,
        onSurface: appColors.mainColor),

        textTheme: TextTheme(
          titleLarge: TextStyle(color: appColors.mainTextColor) ,
          titleMedium: TextStyle(color: appColors.mainTextColor) ,
          titleSmall: TextStyle(color: appColors.mainTextColor) ,
          displayLarge: TextStyle(color: appColors.mainTextColor) ,
          displayMedium: TextStyle(color: appColors.mainTextColor) ,
          displaySmall: TextStyle(color: appColors.mainTextColor) ,
          bodyLarge: TextStyle(color: appColors.mainTextColor) ,
          bodyMedium: TextStyle(color: appColors.mainTextColor) ,
          bodySmall: TextStyle(color: appColors.mainTextColor) ,) ,

    scaffoldBackgroundColor: appColors.backgroundColor,
    appBarTheme: AppBarTheme(
      backgroundColor: appColors.backgroundColor,
    ),
    inputDecorationTheme: InputDecorationTheme(
      suffixIconColor: appColors.disableColor,
      prefixIconColor: appColors.disableColor,
      border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(width: 1 , color: appColors.mainColor)
      ),
      focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(width: 1 , color: appColors.mainColor)
      ),
      focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(width: 1 , color: appColors.errorColor),
      ),
      errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(width: 1 , color: appColors.errorColor)
      ),
      disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(width: 1 , color: appColors.mainColor)
      ),
      enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(width: 1 , color: appColors.mainColor)
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(16)) ,
          minimumSize: Size(double.infinity, 56),
          textStyle: TextStyle(
              fontSize: 16 ,
              fontWeight: .bold
          )
      )
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: appColors.mainColor,
        foregroundColor: Colors.white ,
        shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(16)) ,
        minimumSize: Size(double.infinity, 56),
        textStyle: TextStyle(
          fontSize: 16 ,
          fontWeight: .bold
        )
      )
    ),

  );




}