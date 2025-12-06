import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsScreen extends StatefulWidget {
  @override
  _SharedPrefsScreenState createState() => _SharedPrefsScreenState();
}

class _SharedPrefsScreenState extends State<SharedPrefsScreen> {
  final nameCtrl = TextEditingController();
  final ageCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  String result = "";

  Future<void> saveData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("name", nameCtrl.text);
    await prefs.setInt("age", int.tryParse(ageCtrl.text) ?? 0);
    await prefs.setString("email", emailCtrl.text);
    await prefs.setString("time", DateTime.now().toString());
  }

  Future<void> showData() async {
    final prefs = await SharedPreferences.getInstance();
    final name = prefs.getString("name");

    if (name == null) {
      setState(() => result = "No data saved!");
      return;
    }

    setState(() {
      result =
      "Name: $name\nAge: ${prefs.getInt("age")}\nEmail: ${prefs.getString("email")}\nLast saved: ${prefs.getString("time")}";
    });
  }

  Future<void> clearData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    setState(() => result = "Data cleared");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Shared Preferences")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: "Name")),
            TextField(controller: ageCtrl, decoration: const InputDecoration(labelText: "Age")),
            TextField(controller: emailCtrl, decoration: const InputDecoration(labelText: "Email")),
            const SizedBox(height: 10),
            ElevatedButton(onPressed: saveData, child: const Text("Save Name")),
            ElevatedButton(onPressed: showData, child: const Text("Show Name")),
            ElevatedButton(onPressed: clearData, child: const Text("Clear")),
            const SizedBox(height: 10),
            Text(result),
          ],
        ),
      ),
    );
  }
}
