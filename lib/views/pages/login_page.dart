import 'package:flutter/material.dart';
import 'package:flutter_app/data/notifier.dart';
import 'package:flutter_app/views/widget_tree.dart';
import 'package:lottie/lottie.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key, required this.tittle});

  final String tittle;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Mock email and password
  static String confirmedEmail = "demo@f.com";
  static String confirmedPwd = "12345";

  var emailController = TextEditingController(text: confirmedEmail);
  var passwordController = TextEditingController(text: confirmedPwd);

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: LayoutBuilder(
              builder: (context, constraints) {
                return FractionallySizedBox(
                  widthFactor: constraints.maxWidth > 500 ? 0.5 : 1,
                  child: Column(
                    children: [
                      SizedBox(
                        width: 300,
                        child: Lottie.asset("assets/lottie/pin-password.json"),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(18.0),
                        child: Column(
                          spacing: 15,
                          children: [
                            TextFormField(
                              controller: emailController,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                labelText: "Email",
                              ),
                            ),
                            TextFormField(
                              controller: passwordController,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                labelText: "Password",
                              ),
                            ),

                            FilledButton(
                              onPressed: () {
                                onLoginPressed();
                              },
                              style: FilledButton.styleFrom(
                                minimumSize: Size(double.infinity, 40),
                                padding: EdgeInsets.symmetric(vertical: 15),
                              ),
                              child: Text(
                                "Continue",
                                style: TextStyle(fontSize: 18),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  void onLoginPressed() {
    selectedPageNotifier.value = 0;
    if (confirmedEmail == emailController.text &&
        confirmedPwd == passwordController.text) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => WidgetTree()),
        (route) => false,
      );
    }
  }
}
