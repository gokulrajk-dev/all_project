import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/pro_heavy_task_controller.dart';

// class homepage extends StatefulWidget {
//   const homepage({super.key});
//
//   @override
//   State<homepage> createState() => _homepageState();
// }
//
// class _homepageState extends State<homepage> {
//   final counter_controller controler = Get.find();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: Center(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Obx(() => Text('${controler.counter.value}')),
//               ElevatedButton(
//                   onPressed: () {
//                     Foreground_Service.start();
//                   },
//                   child: Text("start the foreground")),
//               ElevatedButton(
//                   onPressed: () {
//                     Foreground_Service.stop();
//                   },
//                   child: Text("stop the foreground")),
//               Obx(
//                 () => NumberPicker(
//                     minValue: 0,
//                     maxValue: 99,
//                     // itemHeight: 100,
//                     value: controler.user_number.value.clamp(0, 99),
//                     onChanged: (value) =>{
//                           controler.user_number.value = value,
//                       controler.set_counter(),
//                         }),
//               ),
//               Obx(() =>
//                   Text('the timer ${controler.user_number.value} minutes')),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

class IsolateDemoPage extends StatefulWidget {
  const IsolateDemoPage({super.key});

  @override
  State<IsolateDemoPage> createState() => _IsolateDemoPageState();
}

class _IsolateDemoPageState extends State<IsolateDemoPage> {
  final pro_heavy_task_controller controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Isolate Demo")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Obx(() => Text("Result: ${controller.result.value}")),
            ElevatedButton(
              onPressed: () {
                controller.send_input_heavy(50000);
              },
              child: const Text("Start Heavy Task"),
            )
          ],
        ),
      ),
    );
  }
}
