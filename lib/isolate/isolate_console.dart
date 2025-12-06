import 'dart:isolate';
import 'dart:math';

void worker(SendPort sendPort) async {
  final random = Random();
  while (true) {
    await Future.delayed(const Duration(seconds: 1));
    sendPort.send(random.nextInt(10) + 1);
  }
}

void main() async {
  final receivePort = ReceivePort();
  int sum = 0;

  final isolate =
  await Isolate.spawn(worker, receivePort.sendPort);

  receivePort.listen((message) {
    sum += message as int;
    print("Received: $message | Sum: $sum");

    if (sum > 100) {
      print("Stopping isolate...");
      isolate.kill(priority: Isolate.immediate);
      receivePort.close();
    }
  });
}
