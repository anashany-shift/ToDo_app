
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:todo/core/models/auth/pages/login_screen.dart';
import 'package:todo/core/service/firebase_functions.dart';

class SettingProvider extends ChangeNotifier{
  ThemeMode currentThemeMode=ThemeMode.light;
  String currentLanguage = "en";


  changeCurrentLanguage(String newLanguage) {
    if (currentLanguage == newLanguage) {
      return;
    }
    currentLanguage = newLanguage;
    notifyListeners();
  }


  changeCurrentTheme(ThemeMode newTheme){
    if(currentThemeMode==newTheme){
      return;
    }
    currentThemeMode=newTheme;
    notifyListeners();
  }
  bool isDark(){
    return currentThemeMode==ThemeMode.dark;
  }
  void logOut(BuildContext context){
    FirebaseAuth.instance.signOut();
    Navigator.pushNamedAndRemoveUntil(context , LoginScreen.routeName, (route) => false);
  }



}