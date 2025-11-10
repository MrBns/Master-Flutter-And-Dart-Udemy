import 'package:flutter/material.dart';
import 'package:flutter_app/data/constant.dart';
import 'package:flutter_app/views/pages/course_page.dart';
import 'package:flutter_app/views/widgets/hero_widget.dart';
import 'package:flutter_app/views/widgets/tp_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // List of data
    List<String> cardsData = [
      KValue.keyConcept,
      KValue.cleanUi,
      KValue.basicLayout,
      KValue.fixBug,
    ];

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.fromLTRB(20, 20, 20, 100),
        child: Column(
          spacing: 10,
          children: [
            HeroWidget(title: "Homepage", nextPage: CoursePage()),
            Column(
              spacing: 10,
              children: [
                ...List.generate(
                  cardsData.length,
                  (index) => TpCard(
                    title: cardsData[index],
                    description: "little dws",
                  ),
                ),
              ],
            ),
            Divider(
              color: Colors.cyanAccent.shade700,
              height: 5.0,
              thickness: 4,
              radius: BorderRadius.all(Radius.circular(10)),
            ),
            SizedBox(height: 100, child: VerticalDivider()),
            FilledButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Halar Hala. Etho complex kere")),
                );
              },
              child: Text("Show Snakbar"),
            ),
            FilledButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog.adaptive(
                      content: Text("Sabina meggi."),
                      title: Text("this is alert title."),
                      actions: [
                        FilledButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text("close"),
                        ),
                      ],
                    );
                  },
                );
              },
              child: Text("Show Alert"),
            ),
          ],
        ),
      ),
    );
  }
}
