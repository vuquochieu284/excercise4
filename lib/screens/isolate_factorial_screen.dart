import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

BigInt factorial(int n) {
  BigInt result = BigInt.one;
  for (int i = 1; i <= n; i++) {
    result *= BigInt.from(i);
  }
  return result;
}

class IsolateFactorialScreen extends StatefulWidget {
  @override
  _IsolateFactorialScreenState createState() =>
      _IsolateFactorialScreenState();
}

class _IsolateFactorialScreenState
    extends State<IsolateFactorialScreen> {
  String status = "Idle";

  Future<void> calculate() async {
    setState(() => status = "Calculating...");
    final result = await compute(factorial, 30000);
    setState(() {
      status =
      "Completed! Result length: ${result.toString().length}";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Isolate Factorial")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(status),
            ElevatedButton(
              onPressed: calculate,
              child: const Text("Start"),
            ),
          ],
        ),
      ),
    );
  }
}
