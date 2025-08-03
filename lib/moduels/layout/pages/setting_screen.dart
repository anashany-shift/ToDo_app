import 'dart:developer';

import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/core/setting_provider/setting_provider.dart';
import 'package:todo/core/theme/app_theme.dart';

class SettingScreen extends StatelessWidget {
  List<String>language=["English","عربي"];
  List<String>themes=["Light","dark"];
   SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var theme=Theme.of(context);
    var provider=Provider.of<SettingProvider>(context);
    return Column(
      children: [
        Container(
          height: 187,
          width: double.infinity,
          color:AppTheme.lightPrimaryColor,
          child: const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 40.0),
                child: Text(
                  'Setting',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontWeight: FontWeight.bold
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height:30,),
              Text(
                  'Language'
                      ,style: theme.textTheme.titleLarge,
              ),
              const SizedBox(height:20,),

              CustomDropdown<String>(
                hintText: 'Select job role',
                items: language,
                initialItem:
                provider.currentLanguage=='en'?language[0]:language[1],
                onChanged: (value) {
                  if(value=='English'){
                    provider.changeCurrentLanguage('en');
                  }
                 else if(value=='عربي'){
                    provider.changeCurrentLanguage('ar');
                  }

                  log('changing value to: $value');
                },
                decoration: CustomDropdownDecoration(
                  closedFillColor: provider.isDark()
                      ?AppTheme.darkPrimaryColor
                      :AppTheme.lightSecondryColor,
                  expandedFillColor:
                  provider.isDark()
                      ?AppTheme.darkPrimaryColor
                      :AppTheme.lightSecondryColor,
                  closedSuffixIcon:  Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color:
                    provider.isDark() ? Colors.white : Colors.black,
                  ),
                  expandedSuffixIcon:  Icon(
                    Icons.keyboard_arrow_up_rounded,
                    color:
                    provider.isDark() ? Colors.white : Colors.black,
                  ),

                ),
              ),
              const SizedBox(height:30,),
              Text('Theme Mode',
                style: theme.textTheme.titleLarge,
              ),
              const SizedBox(height:20,),

              CustomDropdown<String>(
                hintText: 'Select job role',
                items: themes,
                initialItem:
                provider.currentThemeMode==ThemeMode.light?themes[0]:themes[1],
                onChanged: (value) {
                  if(value=="Light"){
                    provider.changeCurrentTheme(ThemeMode.light);
                  }
                  if(value=="dark"){
                    provider.changeCurrentTheme(ThemeMode.dark);
                  }
                  log('changing value to: $value');
                },
                decoration: CustomDropdownDecoration(
                  closedFillColor: provider.isDark()
                      ?AppTheme.darkPrimaryColor
                      :AppTheme.lightSecondryColor,
                  expandedFillColor:
                  provider.isDark()
                      ?AppTheme.darkPrimaryColor
                      :AppTheme.lightSecondryColor,
                  closedSuffixIcon:  Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color:
                    provider.isDark() ? Colors.white : Colors.black,
                  ),
                  expandedSuffixIcon:  Icon(
                    Icons.keyboard_arrow_up_rounded,
                    color:
                    provider.isDark() ? Colors.white : Colors.black,
                  ),


                ),
              ),

            ],
          ),
        ),
        const SizedBox(height: 100,),
        // IconButton(onPressed: (){
        //   provider.logOut(context);
        // }, icon: const Icon(Icons.logout,size: 50,)),
        InkWell(
          onTap: (){
            showLogoutConfirmation(context,provider,theme);

          },
          child: Container(
            height: 50,
            width: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color:provider.isDark()?AppTheme.darkPrimaryColor:AppTheme.lightSecondryColor,
            ),
            child:Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text('Logout',style: theme.textTheme.bodyLarge,),
                Icon(Icons.logout,color: provider.isDark()?Colors.white:Colors.black,),
              ],
            )
          ),
        )

      ],
    );
  }
  void showLogoutConfirmation(BuildContext context,SettingProvider provider,ThemeData theme) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                 Text(
                  'Logout',
                  style:theme.textTheme.bodyLarge ,
                ),
                const SizedBox(height: 16),
                 Text(
                  'Are you sure you want to log out?',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall,
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // No Button with Blue Background
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: TextButton(
                        onPressed: () {
                          Navigator.of(context).pop(); // Dismiss the dialog
                        },
                        child: const Text(
                          'No',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                    // Yes Button with Red Background
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: TextButton(
                        onPressed: () {
                          Navigator.of(context).pop(); // Dismiss the dialog
                          provider.logOut(context); // Handle the logout logic
                        },
                        child: const Text(
                          'Yes',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
