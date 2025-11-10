import 'package:flutter/material.dart';
import 'package:flutter_app/data/constant.dart';

class TpCard extends StatelessWidget {
  const TpCard({super.key, required this.title, required this.description});

  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Card(
        margin: EdgeInsets.zero,
        child: Padding(
          padding: EdgeInsetsDirectional.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: KTextStyle.titleTealText),
              Text(description),
            ],
          ),
        ),
      ),
    );
  }
}
