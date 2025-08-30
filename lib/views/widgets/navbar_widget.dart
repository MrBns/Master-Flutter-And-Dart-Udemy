import 'package:flutter/material.dart';
import 'package:flutter_app/data/notifier.dart';

class NavbarWidget extends StatelessWidget {
  const NavbarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: selectedPageNotifier,
      builder: (context, selectedPageIndex, child) {
        return NavigationBar(
          selectedIndex: selectedPageIndex,
          onDestinationSelected: (value) {
            selectedPageNotifier.value = value;
          },
          destinations: [
            NavigationDestination(icon: Icon(Icons.home), label: "Home"),
            NavigationDestination(icon: Icon(Icons.person), label: "Profile"),
          ],
        );
      },
    );
  }
}
