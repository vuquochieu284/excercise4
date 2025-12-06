import 'package:flutter/material.dart';

class ListViewScreen extends StatelessWidget {
  final List<String> contacts =
  List.generate(20, (index) => "Contact ${index + 1}");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Contacts List")),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const CircleAvatar(
              backgroundImage: NetworkImage(
                  "https://via.placeholder.com/150"),
            ),
            title: Text(contacts[index]),
            subtitle: const Text("0123 456 789"),
          );
        },
      ),
    );
  }
}
