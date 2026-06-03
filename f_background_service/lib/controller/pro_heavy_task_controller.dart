import 'package:get/get.dart';
import 'dart:isolate';

import '../isolate_heavy_task/pro_heavy_task.dart';

class pro_heavy_task_controller extends GetxController{
  SendPort? main_send_port;
  var result= 0.obs;

  @override
  void onInit() {
    heavys_task_controller();
    super.onInit();
  }

  Future<void> heavys_task_controller()async{
    final ReceivePort mainReceivePort1 =ReceivePort();

    await Isolate.spawn(pro_heavy_task, mainReceivePort1.sendPort);

    main_send_port = await mainReceivePort1.first;

    final ReceivePort secondReceivePort2=ReceivePort();

    main_send_port!.send(secondReceivePort2.sendPort);

    secondReceivePort2.listen((message){
      if(message is int){
        result.value=message;
      }
    });

  }

  void send_input_heavy(int a){
    main_send_port?.send(a);
  }
}

