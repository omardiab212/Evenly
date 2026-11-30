import 'package:evently_app/core/theme/app_colors.dart';
import 'package:evently_app/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppConfig extends ChangeNotifier {

  AppConfig(this.themeMode, this.locale ) ;

  ThemeData get lightAppMode => AppTheme(LightAppColors()).theme;

  ThemeData get darkAppMode => AppTheme(DarkAppColors()).theme;

  ThemeMode themeMode ;

  String locale ;

  Future <void> changeTheme(ThemeMode theme) async{
    themeMode = theme;
    notifyListeners();
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance() ;
    sharedPreferences.setBool("theme",theme == ThemeMode.light) ;
  }

  Future <void> changeLanguage(String lang) async{
    locale = lang ;
    notifyListeners();
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance() ;
    sharedPreferences.setString("locale", lang) ;

  }
}
