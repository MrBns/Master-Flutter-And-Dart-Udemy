import 'package:flutter/material.dart';
import 'package:flutter_app/data/constant.dart';
import 'package:flutter_app/data/notifier.dart';
import 'package:flutter_app/views/pages/home_page.dart';
import 'package:flutter_app/views/pages/profile_page.dart';
import 'package:flutter_app/views/pages/settings_page.dart';
import 'package:flutter_app/views/widgets/navbar_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum WidgetTreePages { homepage, profilePage }

Map<WidgetTreePages, Widget> pagesMap = {
  WidgetTreePages.homepage: HomePage(),
  WidgetTreePages.profilePage: ProfilePage(),
};

List<Widget> pages = [HomePage(), ProfilePage()];

class WidgetTree extends StatelessWidget {
  const WidgetTree({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ValueListenableBuilder(
        valueListenable: selectedPageNotifier,
        builder: (context, selectedPage, child) {
          return pages[selectedPage];
        },
      ),
      extendBody: true,
      appBar: AppBar(
        title: Text("Hello Flutter"),
        actions: [
          IconButton(
            onPressed: () async {
              final prefs = await SharedPreferences.getInstance();

              isDarkModeNotifier.value = !isDarkModeNotifier.value;
              await prefs.setBool(
                KContstant.themeModeKey,
                isDarkModeNotifier.value,
              );
            },
            icon: ValueListenableBuilder(
              valueListenable: isDarkModeNotifier,
              builder: (context, value, child) {
                return Icon(value ? Icons.light_mode : Icons.dark_mode);
              },
            ),
          ),
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SettingsPage(title: "Setting Page"),
                ),
              );
            },
            icon: Icon(Icons.settings),
          ),
        ],
      ),
      bottomNavigationBar: NavbarWidget(),
    );
  }
}
