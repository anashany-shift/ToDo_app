import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class AppTheme {
  static const Color lightPrimaryColor = Color(0xff5D9CEC);
  static const Color lightSecondryColor = Color(0xffFFFFFF);
  static const Color darkPrimaryColor = Color(0xff141922);
  static const Color darkSecondryColor = Color(0xff5D9CEC);
  static ThemeData lightTheme = ThemeData(
      useMaterial3: false,
      scaffoldBackgroundColor: const Color(0xffDFECDB),
      textTheme: const TextTheme(
        titleLarge: TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
        bodyLarge: TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.w600,
          color: Colors.black,
        ),
        bodyMedium: TextStyle(
          fontSize: 25,
          fontWeight: FontWeight.w400,
          color: Colors.black,
        ),
        bodySmall: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w400,
          color: Colors.black,
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          selectedIconTheme: IconThemeData(color: Colors.blue, size: 30),
          unselectedIconTheme: IconThemeData(color: Colors.grey, size: 30),
          showUnselectedLabels: true,
          showSelectedLabels: false,
          elevation: 0,
          backgroundColor: Colors.transparent),
      bottomAppBarTheme: const BottomAppBarTheme(
        shape: CircularNotchedRectangle(),
        color: Colors.white,
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        shape: OutlineInputBorder(
          borderRadius: BorderRadius.circular(360),
          borderSide: const BorderSide(color: Colors.white, width: 4),
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        showDragHandle: true,
        dragHandleColor: Colors.grey,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(15), topRight: Radius.circular(15))
        ),
        backgroundColor: lightSecondryColor
      ),
    inputDecorationTheme: const InputDecorationTheme(
        contentPadding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 12.0),
      hintStyle: TextStyle(color: Colors.grey,fontSize: 20),

    ),
      dialogTheme: DialogTheme(
        backgroundColor: lightSecondryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
        ),

  )



  );
  static ThemeData darkTheme = ThemeData(
      useMaterial3: false,
      scaffoldBackgroundColor: const Color(0xff060e1e),
      textTheme: const TextTheme(
        titleLarge: TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        bodyLarge: TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
        bodyMedium: TextStyle(
          fontSize: 25,
          fontWeight: FontWeight.w400,
          color: Colors.white,
        ),
        bodySmall: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w400,
          color: lightSecondryColor,
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          selectedIconTheme: IconThemeData(color: Colors.blue, size: 30),
          unselectedIconTheme: IconThemeData(color: Colors.white, size: 30),
          showUnselectedLabels: true,
          showSelectedLabels: false,
          elevation: 0,
          backgroundColor: Colors.transparent),
      bottomAppBarTheme: const BottomAppBarTheme(
        shape: CircularNotchedRectangle(),
        color: darkPrimaryColor,
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        shape: OutlineInputBorder(
          borderRadius: BorderRadius.circular(360),
          borderSide: BorderSide.none,
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
      showDragHandle: true,
          dragHandleColor: Colors.white,

          shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(15), topRight: Radius.circular(15))
      ),
      backgroundColor: darkPrimaryColor
  ),
      inputDecorationTheme: const InputDecorationTheme(
          contentPadding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 12.0),
          hintStyle: TextStyle(color: Colors.white,fontSize: 20)
      ),
      dialogTheme: DialogTheme(
        backgroundColor: darkPrimaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
        ),

      )
  );
}
