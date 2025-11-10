import 'package:flutter/material.dart';

class ExpandedFlexPage extends StatelessWidget {
  const ExpandedFlexPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Expanded(child: Container(color: Colors.teal)),
          Divider(),
          Flexible(
            flex: 2,
            child: Container(
              width: double.infinity,
              height: double.infinity,
              color: Colors.orange,
              child: Text("Hello Mother fucker", textAlign: TextAlign.center),
            ),
          ),
        ],
      ),
    );
  }
}
