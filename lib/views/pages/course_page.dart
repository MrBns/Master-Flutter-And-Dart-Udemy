import 'package:flutter/material.dart';
import 'package:flutter_app/schema/activity_schema.dart';
import 'package:flutter_app/views/pages/onboarding_page.dart';
import 'package:flutter_app/views/widgets/hero_widget.dart';
import 'package:http/http.dart' as http;
import "dart:convert" as convert;

class CoursePage extends StatefulWidget {
  const CoursePage({super.key});

  @override
  State<CoursePage> createState() => _CoursePageState();
}

class _CoursePageState extends State<CoursePage> {
  late Future<ActivitySchema?> activity;
  @override
  void initState() {
    activity = getData();
    super.initState();
  }

  Future<ActivitySchema?> getData() async {
    Uri uri = Uri.parse("https://bored-api.appbrewery.com/random");

    var res = await http.get(uri);
    if (res.statusCode == 200) {
      // Wait for 2 seconds before processing the response
      await Future.delayed(const Duration(seconds: 1));
      return ActivitySchema.fromJson(
        convert.jsonDecode(res.body) as Map<String, dynamic>,
      );
    } else {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: FutureBuilder(
        future: activity,
        builder: (context, asyncSnapshot) {
          if (asyncSnapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (asyncSnapshot.hasData) {
            return SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.fromLTRB(20, 20, 20, 100),
                child: Column(
                  spacing: 10,
                  children: [
                    HeroWidget(title: "Courses", nextPage: OnboardingPage()),
                    // Render the ActivitySchema object fields
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Activity: ${asyncSnapshot.data!.activity}"),
                        Text(
                          "Availability: ${asyncSnapshot.data!.availability}",
                        ),
                        Text("Type: ${asyncSnapshot.data!.type}"),
                        Text(
                          "Participants: ${asyncSnapshot.data!.participants}",
                        ),
                        Text("Price: ${asyncSnapshot.data!.price}"),
                        Text(
                          "Accessibility: ${asyncSnapshot.data!.accessibility}",
                        ),
                        Text("Duration: ${asyncSnapshot.data!.duration}"),
                        Text(
                          "Kid Friendly: ${asyncSnapshot.data!.kidFriendly ? 'Yes' : 'No'}",
                        ),
                        Text("Link: ${asyncSnapshot.data!.link}"),
                        Text("Key: ${asyncSnapshot.data!.key}"),
                      ],
                    ),
                  ],
                ),
              ),
            );
          } else {
            return Center(child: Text("Error"));
          }
        },
      ),
    );
  }
}
