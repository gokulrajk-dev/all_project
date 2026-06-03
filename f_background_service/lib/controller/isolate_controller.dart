import 'dart:isolate';
import 'package:get/get.dart';
import '../isolate_heavy_task/heavy_task.dart';

class HeavyTaskController extends GetxController {
  SendPort? isolateSendPort;

  // UI result
  var result = 0.obs;

  @override
  void onInit() {
    super.onInit();
    startIsolate();
  }

  Future<void> startIsolate() async {

    // 1️⃣ Main isolate receive port to go background
    final ReceivePort mainReceivePort = ReceivePort();

    // 2️⃣ create a new Spawn background isolate communicate to
    await Isolate.spawn(heavyTaskEntryPoint, mainReceivePort.sendPort);

    //  First message = SendPort of BACKGROUND isolate
    // store background sendport SendPort1.send(Receive_Port.sendPort);
    isolateSendPort = await mainReceivePort.first;

    // Create another port for receiving results
    final ReceivePort resultPort = ReceivePort();

    //  Tell background isolate to send results to resultPort communicate to
    // if (message is SendPort) {
    //   SendPort2 = message;
    //   return;
    // }
    isolateSendPort!.send(resultPort.sendPort);

    //  Listen for results
    // 🔟 receive SendPort2?.send(result);
    resultPort.listen((message) {
      if (message is int) {
        result.value = message;
      }
    });
  }

  void runHeavyTask(int n) {
    // 6️⃣ this communicate to
    // int number = message;
    // // Heavy calculation starts
    // int result = 0;
    // for (int i = 1; i <= number; i++) {
    //   result += i;
    // }
    isolateSendPort?.send(n);
  }
}