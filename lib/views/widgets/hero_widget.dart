import 'package:flutter/material.dart';

class HeroWidget extends StatelessWidget {
  const HeroWidget({super.key, required this.title, this.nextPage});

  final String title;
  final Widget? nextPage;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: GestureDetector(
        onTap: nextPage != null
            ? () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return nextPage!;
                    },
                  ),
                );
              }
            : null,
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Hero(
              tag: "hero1",
              child: AspectRatio(
                aspectRatio: 1920 / 1080,
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.all(Radius.circular(20)),
                  child: Image.asset(
                    "assets/images/welcome.png",
                    fit: BoxFit.cover,
                    color: Colors.amber,
                    colorBlendMode: BlendMode.softLight,
                  ),
                ),
              ),
            ),

            Positioned(
              bottom: 10,
              child: Text(
                title,
                style: TextStyle(
                  backgroundColor: Colors.black54,
                  fontSize: 30.0,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
