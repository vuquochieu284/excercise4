import 'package:flutter/material.dart';

import 'screens/list_view_screen.dart';
import 'screens/grid_view_screen.dart';
import 'screens/shared_prefs_screen.dart';
import 'screens/async_screen.dart';
import 'screens/isolate_factorial_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
        scaffoldBackgroundColor: const Color(0xFFF5F6FA),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Widget menuItem({
    required BuildContext context,
    required IconData icon,
    required String title,
    required Widget page,
    Color? color,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color ?? Colors.indigo,
          child: Icon(icon, color: Colors.white),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => page),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Flutter Exercises"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Exercise Modules",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            Expanded(
              child: ListView(
                children: [
                  menuItem(
                    context: context,
                    icon: Icons.list,
                    title: "ListView Exercise",
                    page: ListViewScreen(),
                    color: Colors.blue,
                  ),
                  menuItem(
                    context: context,
                    icon: Icons.grid_view,
                    title: "GridView Exercise",
                    page: GridViewScreen(),
                    color: Colors.green,
                  ),
                  menuItem(
                    context: context,
                    icon: Icons.save,
                    title: "Shared Preferences",
                    page: SharedPrefsScreen(),
                    color: Colors.orange,
                  ),
                  menuItem(
                    context: context,
                    icon: Icons.timer,
                    title: "Async / Future",
                    page: AsyncScreen(),
                    color: Colors.purple,
                  ),
                  menuItem(
                    context: context,
                    icon: Icons.memory,
                    title: "Isolate & Heavy Task",
                    page: IsolateFactorialScreen(),
                    color: Colors.redAccent,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
