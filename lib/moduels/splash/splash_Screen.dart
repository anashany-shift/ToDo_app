import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:todo/core/models/auth/pages/create_account_screen.dart';
import 'package:todo/core/models/auth/pages/login_screen.dart';
import 'package:todo/core/service/firebase_functions.dart';
import 'package:todo/moduels/layout/layout_Screen.dart';

class SplashScreen extends StatefulWidget {
  static const String routeName ='/';

  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Future.delayed(const Duration(seconds: 3),(){
      if(FirebaseAuth.instance.currentUser!=null){
        Navigator.pushNamedAndRemoveUntil(context, LayoutScreen.routeName, (route) => false);
      }else {
        Navigator.pushNamedAndRemoveUntil(context, LoginScreen.routeName, (route) => false);
      }


    });
    
    
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset('assets/logo/logo.png'),
      ),



    );
  }
}
