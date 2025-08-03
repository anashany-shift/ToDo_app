import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/core/setting_provider/setting_provider.dart';
import 'package:todo/core/theme/app_theme.dart';
import 'package:todo/moduels/layout/manger/provider.dart';
import 'package:todo/moduels/layout/pages/widget/add_tsk_widget.dart';

class LayoutScreen extends StatelessWidget {
  static const String routeName = 'LayoutScreen';
  const LayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var settingprovider = Provider.of<SettingProvider>(context);
    return ChangeNotifierProvider(
      create: (context) => MainProvider()..getUser(),
      child: Selector<MainProvider, int>(
        selector: (p0, p1) => p1.selectedIndex,
        builder: (context, selectedIndex, child) {
          var provider = Provider.of<MainProvider>(context, listen: false);
          return Scaffold(
            backgroundColor: settingprovider.isDark()
                ? AppTheme.darkTheme.scaffoldBackgroundColor
                : AppTheme.lightTheme.scaffoldBackgroundColor,
            floatingActionButtonLocation:
                FloatingActionButtonLocation.centerDocked,
            floatingActionButton: FloatingActionButton(
              shape: OutlineInputBorder(
                borderRadius: BorderRadius.circular(360),
                borderSide: const BorderSide(color: Colors.white, width: 4),
              ),
              onPressed: () {
                showModalBottomSheet(
                  showDragHandle: true,
                  shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(15),
                          topRight: Radius.circular(15))),
                  context: context,
                  builder: (context) {
                    return ChangeNotifierProvider.value(
                        value: provider, child: AddTaskWidget());
                  },
                );
              },
              child: const Icon(Icons.add),
            ),
            bottomNavigationBar: ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(15),
                topRight: Radius.circular(15),
              ),
              child: BottomAppBar(
                notchMargin: 8,
                child: BottomNavigationBar(
                  currentIndex: selectedIndex,
                  onTap: provider.setIndex,

                  items: const [
                    BottomNavigationBarItem(
                        icon: Icon(
                          Icons.menu,

                        ),
                        label: 'Tasks'),
                    BottomNavigationBarItem(
                        icon: Icon(
                          Icons.settings,

                        ),
                        label: 'Settings'),
                  ],
                ),
              ),
            ),
            body: provider.screens[selectedIndex],
          );
        },
      ),
    );
  }
}
