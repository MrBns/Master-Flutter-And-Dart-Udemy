import 'package:flutter/material.dart';
import 'package:flutter_app/views/pages/expandec_flex_page.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key, required this.title});

  final String title;

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  var controller = TextEditingController();
  bool? isChecked = false;
  bool isSwitched = false;
  var sliderValue = 30.0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 10,
            children: [
              Row(
                spacing: 20,
                children: [
                  DropdownButton(
                    value: "e1",
                    items: [
                      DropdownMenuItem(
                        value: "e1",
                        child: Text("Sabina Yesmin"),
                      ),
                      DropdownMenuItem(
                        value: "e2",
                        child: Text("Sabina Yesmin"),
                      ),
                      DropdownMenuItem(
                        value: "e3",
                        child: Text("Sabina Yesmin"),
                      ),
                    ],
                    onChanged: (value) {},
                  ),

                  Expanded(
                    child: FilledButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return ExpandedFlexPage();
                            },
                          ),
                        );
                      },
                      child: const Text("Go to Flex"),
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    margin: EdgeInsets.only(bottom: 10),
                    child: Text(
                      "Enter Your Name Here",
                      style: TextStyle(),
                      textAlign: TextAlign.start,
                    ),
                  ),
                  TextField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      floatingLabelBehavior: FloatingLabelBehavior.never,
                      prefixIcon: Icon(Icons.person),
                    ),
                    controller: controller,
                    onEditingComplete: () {
                      setState(() {});
                    },
                  ),
                ],
              ),

              // Showing Text data conditionally
              if (controller.text.isNotEmpty) Text(controller.text),
              Checkbox(
                tristate: true,
                value: isChecked,
                fillColor: WidgetStateProperty.resolveWith((states) {
                  if (states.contains(WidgetState.selected)) {
                    return Colors.green;
                  }

                  return Colors.transparent;
                }),
                onChanged: (value) {
                  setState(() {
                    isChecked = value;
                  });
                },
              ),
              CheckboxListTile(
                value: isChecked,
                tristate: true,
                title: Text("Hello. Sabina Yesmin"),
                checkboxShape: CircleBorder(),
                onChanged: (value) {
                  setState(() {
                    isChecked = value;
                  });
                },
              ),

              Switch.adaptive(
                value: isSwitched,
                onChanged: (value) {
                  setState(() {
                    isSwitched = value;
                  });
                },
              ),
              ColoredBox(
                color: const Color.fromARGB(57, 0, 184, 212),
                child: SwitchListTile(
                  value: isSwitched,
                  title: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Switch me"),
                      Text(
                        "you must switch it if you are not rich.",
                        style: TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                  onChanged: (value) {
                    setState(() {
                      isSwitched = value;
                    });
                  },
                ),
              ),
              Slider.adaptive(
                min: 10.0,
                max: 100.0,
                divisions: 50,
                value: sliderValue,
                onChanged: (value) {
                  setState(() {
                    sliderValue = value;
                  });
                },
              ),
              InkWell(
                splashColor: const Color.fromARGB(34, 77, 182, 172),
                child: Container(
                  width: double.infinity,
                  height: 200,
                  color: Colors.white12,
                ),
                onTap: () {
                  print("image selected");
                },
              ),
              InkWell(
                onTap: () {
                  // Handle tap
                },
                child: Ink(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(
                        'assets/images/image.png',
                      ), // Or NetworkImage, FileImage
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: SizedBox(
                    // Or specify width/height directly in Ink
                    width: double.infinity,
                    height: 200,
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                ),
                child: Text("click me"),
              ),
              ElevatedButton(onPressed: () {}, child: Text("click me")),
              FilledButton.tonalIcon(
                onPressed: () {},
                label: Text("Click Me"),
                icon: Icon(Icons.access_alarm),
              ),
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(),
                child: Text("Click Me"),
              ),
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.tealAccent.shade700, width: 1),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50), // Outline radius
                  ),
                ),
                child: Text("Click Me"),
              ),
              CloseButton(),
              BackButton(),
            ],
          ),
        ),
      ),
    );
  }
}
