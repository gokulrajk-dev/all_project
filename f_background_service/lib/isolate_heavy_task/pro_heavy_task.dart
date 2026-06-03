import 'dart:isolate';

@pragma('vm:entry-point')
void pro_heavy_task(SendPort sendport1){
  final ReceivePort receivePort =ReceivePort();

  sendport1.send(receivePort.sendPort);

  SendPort? sendport2;

  receivePort.listen((message){
    if(message is SendPort){
      sendport2=message;
      return;
    }

    int number = message;
    int result =0;
    for(int i=1;i<=number ; i++){
      result +=i;
    }
    sendport2?.send(result);
  });

}