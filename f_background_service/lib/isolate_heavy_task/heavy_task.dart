import 'dart:isolate';

@pragma('vm:entry-point')
void heavyTaskEntryPoint(SendPort SendPort1) {

  // 3️⃣ Background isolate creates a port to RECEIVE tasks from UI isolate
  final ReceivePort receivePort = ReceivePort();

  // 4️⃣ Send THIS port's SendPort to UI isolate
  // (UI uses this to send heavy task numbers)
  // await Isolate.spawn(heavyTaskEntryPoint, mainReceivePort.sendPort);
  SendPort1.send(receivePort.sendPort);

  // This port will store UI's SendPort to return results
  SendPort? SendPort2;

  // 7️⃣ Background isolate listens for messages:
  receivePort.listen((message) {

    // 5️⃣ If message is SendPort, then UI is sending its own port
    // (Background will use this for sending output)
    // isolateSendPort!.send(resultPort.sendPort);
    if (message is SendPort) {
      SendPort2 = message;
      return;
    }


    // 8️⃣ If message is not SendPort → It is a number to process
    //response for isolateSendPort?.send(n);
    int number = message;

    // Heavy calculation starts
    int result = 0;
    for (int i = 1; i <= number; i++) {
      result += i;
    }

    //9️⃣ Send result back to UI isolate
    // comminiate to resultPort.listen((message) {
    //       if (message is int) {
    //         result.value = message;
    //       }
    //     });
    SendPort2?.send(result);
  });
}

