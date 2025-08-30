import 'package:flutter/material.dart';
import 'package:flutter_app/data/notifier.dart';
import 'package:flutter_app/views/widget_tree.dart';

void main() {
  runApp(MyApp());
}

//  Material App
// Scaffold
//Apptitle
// Bottom navigation SetState

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<StatefulWidget> createState() {
    return _MyAppState();
  }
}

class _MyAppState extends State<MyApp> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: appThemeModeNotifier,
      builder: (context, selectedTheme, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,

          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.cyan,
              brightness: selectedTheme,
            ),
          ),
          home: WidgetTree(),
        );
      },
    );
  }
}
