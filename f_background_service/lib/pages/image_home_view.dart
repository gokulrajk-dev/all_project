// // lib/views/home_view.dart
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../controller/image_controller.dart';
//
//
// class HomeView extends StatelessWidget {
//   final ImageController controller = Get.put(ImageController());
//
//   HomeView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Background Isolate Image Processing')),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             Obx(() {
//               final file = controller.selectedImage.value;
//               return Container(
//                 height: 200,
//                 width: double.infinity,
//                 color: Colors.grey[200],
//                 child: file != null
//                     ? Image.file(file, fit: BoxFit.contain)
//                     : const Center(child: Text('No image selected')),
//               );
//             }),
//             const SizedBox(height: 12),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 ElevatedButton.icon(
//                   onPressed: controller.pickImage,
//                   icon: const Icon(Icons.photo_library),
//                   label: const Text('Select Image'),
//                 ),
//                 const SizedBox(width: 12),
//                 Obx(() => ElevatedButton.icon(
//                   onPressed: controller.selectedImage.value == null || controller.isProcessing.value
//                       ? null
//                       : () => controller.startCompression(),
//                   icon: controller.isProcessing.value
//                       ? const SizedBox(
//                       height: 16, width: 16, child: CircularProgressIndicator(strokeWidth: 2))
//                       : const Icon(Icons.play_arrow),
//                   label: Text(controller.isProcessing.value ? 'Processing...' : 'Start Processing'),
//                 )),
//               ],
//             ),
//             const SizedBox(height: 16),
//             Obx(() {
//               final out = controller.processedImage.value;
//               if (out == null) return const SizedBox();
//               return Column(
//                 children: [
//                   Container(height: 200, width: double.infinity, child: Image.file(out, fit: BoxFit.contain)),
//                   const SizedBox(height: 8),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       // ElevatedButton.icon(
//                       //   onPressed: controller.saveProcessedImageToInternal,
//                       //   icon: const Icon(Icons.download),
//                       //   label: const Text('Download Processed Image'),
//                       // ),
//                       const SizedBox(width: 12),
//                       ElevatedButton.icon(
//                         onPressed: () async {
//                           // Optionally open the file with a share plugin or file viewer
//                         },
//                         icon: const Icon(Icons.delete),
//                         label: const Text('Delete Temp'),
//                         style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
//                       ),
//                     ],
//                   )
//                 ],
//               );
//             })
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/image_controller.dart';



class HomeView extends StatelessWidget {
  final ImageController contollrer = Get.put(ImageController());


  HomeView({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Background Isolate Image Compression')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Obx(() => Container(
              height: 200,
              width: double.infinity,
              color: Colors.grey[300],
              child: contollrer.image.value != null
                  ? Image.file(contollrer.image.value!, fit: BoxFit.contain)
                  : const Center(child: Text('No image selected')),
            )),


            const SizedBox(height: 20),


            ElevatedButton(
              onPressed: contollrer.pickImage,
              child: const Text('Select Image'),
            ),


            const SizedBox(height: 20),


            Obx(() => contollrer.isProcessing.value
                ? const CircularProgressIndicator()
                : ElevatedButton(
              onPressed: contollrer.image.value == null
                  ? null
                  : contollrer.compressImage,
              child: const Text('Start Compression'),
            )),


            const SizedBox(height: 20),


            Obx(() {
              if (contollrer.outputImage.value == null) return const SizedBox();


              return Column(
                children: [
                  Image.file(contollrer.outputImage.value!, height: 200),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    // onPressed: contollrer.saveOutput,
                    onPressed: () {  },
                    child: const Text('Download Processed Image'),
                  ),
                ],
              );
            }),
            // Obx(() => ElevatedButton.icon(
            //   onPressed: controller.selectedImage.value == null || controller.isProcessing.value
            //       ? null
            //       : () => controller.startCompression(),
            //   icon: controller.isProcessing.value
            //       ? const SizedBox(
            //       height: 16, width: 16, child: CircularProgressIndicator(strokeWidth: 2))
            //       : const Icon(Icons.play_arrow),
            //   label: Text(controller.isProcessing.value ? 'Processing...' : 'Start Processing'),
            // )),
          ],
        ),
      ),
    );
  }
}