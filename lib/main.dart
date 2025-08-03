import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/core/models/auth/pages/create_account_screen.dart';
import 'package:todo/core/models/auth/pages/login_screen.dart';
import 'package:todo/core/setting_provider/setting_provider.dart';
import 'package:todo/core/theme/app_theme.dart';
import 'package:todo/moduels/layout/layout_Screen.dart';
import 'package:todo/moduels/layout/pages/edit_task_layout.dart';

import 'firebase_options.dart';
import 'moduels/splash/splash_Screen.dart';

void main()async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  ///to make data localyStored and didn't store in fire base
  ///but should delete await /async in firebase Function
  // FirebaseFirestore.instance.disableNetwork();

  runApp( ChangeNotifierProvider(
      create: (context) => SettingProvider(),
      child: MyApp()));
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    var provider=Provider.of<SettingProvider>(context);
    return MaterialApp(
      title: 'TODo App',

      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: provider.currentThemeMode,
      routes: {
        SplashScreen.routeName:(_) => SplashScreen(),
        LayoutScreen.routeName:(_) => LayoutScreen(),
        CreateAccountScreen.routeName:(_) => CreateAccountScreen(),
        LoginScreen.routeName:(_) => LoginScreen(),
        EditTaskLayout.routeName:(_) => EditTaskLayout(),
      },
      initialRoute: SplashScreen.routeName,



    );
  }
}
