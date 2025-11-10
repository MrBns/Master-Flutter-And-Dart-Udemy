import 'package:flutter/material.dart';
import 'package:flutter_app/data/constant.dart';
import 'package:flutter_app/views/pages/login_page.dart';
import 'package:lottie/lottie.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  margin: const EdgeInsets.only(bottom: 100),
                  child: Lottie.asset("assets/lottie/hi.json"),
                ),
                Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: Column(
                    spacing: 15,
                    children: [
                      Text(
                        "Flutter Map is Awesome. he thought me to how I can build awesome app with flutter.",
                        style: KTextStyle.descriptionText,
                        textAlign: TextAlign.center,
                      ),
                      FilledButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  LoginPage(tittle: "Register"),
                            ),
                          );
                        },
                        style: FilledButton.styleFrom(
                          minimumSize: Size(double.infinity, 40),
                          padding: EdgeInsets.symmetric(vertical: 15),
                        ),
                        child: Text("Next", style: TextStyle(fontSize: 18)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
