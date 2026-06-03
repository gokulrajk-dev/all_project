// // lib/controllers/image_controller.dart
// import 'dart:io';
// import 'dart:isolate';
// import 'package:get/get.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:path_provider/path_provider.dart';
//
// import '../isolate_heavy_task/image_isolate.dart';
//
//
// class ImageController extends GetxController {
//   final Rx<File?> selectedImage = Rx<File?>(null);
//   final Rx<File?> processedImage = Rx<File?>(null);
//   final RxBool isProcessing = false.obs;
//   final ImagePicker _picker = ImagePicker();
//
//   /// Pick image from gallery
//   Future<void> pickImage() async {
//     final XFile? xfile = await _picker.pickImage(source: ImageSource.gallery);
//     if (xfile == null) return;
//     selectedImage.value = File(xfile.path);
//     processedImage.value = null;
//   }
//
//   /// Start processing in a background isolate
//   Future<void> startProcessing({int quality = 70}) async {
//     final input = selectedImage.value;
//     if (input == null) return;
//     isProcessing.value = true;
//
//     final receivePort = ReceivePort();
//
//     // Spawn isolate
//     await Isolate.spawn(
//       isolateImageWorker,
//       {
//         'sendPort': receivePort.sendPort,
//         'inputPath': input.path,
//         'quality': quality,
//       },
//     );
//
//     // Wait for response
//     final response = await receivePort.first as Map;
//
//     isProcessing.value = false;
//
//     if (response.containsKey('error')) {
//       Get.snackbar('Error', 'ouuhbojhouphoupihoiuoiihphuhi');
//       return;
//     }
//
//     final String outPath = response['path'];
//     processedImage.value = File(outPath);
//   }
//
//   /// Save processed image to app document directory (internal storage)
//   Future<void> saveProcessedImageToInternal() async {
//     final out = processedImage.value;
//     if (out == null) {
//       Get.snackbar('No image', 'No processed image to save');
//       return;
//     }
//
//     final dir = await getApplicationDocumentsDirectory();
//     final path = '${dir.path}/processed_${DateTime.now().millisecondsSinceEpoch}.jpg';
//     final File saved = await out.copy(path);
//
//     Get.snackbar('Saved', 'Saved to ${saved.path}', snackPosition: SnackPosition.BOTTOM);
//   }
//
//   /// Optional: delete cached processed images
//   Future<void> clearTempProcessed() async {
//     final tmp = await getTemporaryDirectory();
//     final files = tmp.listSync().whereType<File>();
//     for (final f in files) {
//       if (f.path.contains('processed_')) {
//         try {
//           await f.delete();
//         } catch (_) {}
//       }
//     }
//   }
// }
//
// import 'dart:io';
// import 'dart:isolate';
// import 'package:get/get.dart';
// import 'package:image_picker/image_picker.dart';
// import '../isolate_heavy_task/image_isolate.dart';
//
// class ImageController extends GetxController {
//   final picker = ImagePicker();
//
//   Rx<File?> selectedImage = Rx<File?>(null);
//   Rx<File?> processedImage = Rx<File?>(null);
//   RxBool isProcessing = false.obs;
//
//   /// Select image from gallery
//   Future<void> pickImage() async {
//     final XFile? choose = await picker.pickImage(source: ImageSource.gallery);
//     if (choose == null) return;
//
//     selectedImage.value = File(choose.path);
//     processedImage.value = null;
//   }
//
//   /// Start background isolate compression
//   Future<void> startCompression() async {
//     if (selectedImage.value == null) return;
//
//     isProcessing.value = true;
//
//     final receivePort = ReceivePort();
//
//     // Spawn the background isolate
//     await Isolate.spawn(
//       imageWorker,
//       {
//         'sendPort': receivePort.sendPort,
//         'inputPath': selectedImage.value!.path,
//         'quality': 50,
//       },
//     );
//
//     // Wait for isolate result
//     final result = await receivePort.first;
//
//     isProcessing.value = false;
//
//     if (result['error'] != null) {
//       Get.snackbar("Error", result['error']);
//       return;
//     }
//
//     processedImage.value = File(result['path']);
//     Get.snackbar("Success", "Image processed");
//   }
// }

import 'dart:async';
import 'dart:io';
import 'dart:isolate';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import '../isolate_heavy_task/image_isolate.dart';



class ImageController extends GetxController {
  final Rx<File?> image = Rx<File?>(null);
  final Rx<File?> outputImage = Rx<File?>(null);
  final RxBool isProcessing = false.obs;


  final ImagePicker picker = ImagePicker();


  Future<void> pickImage() async {
    final XFile? x = await picker.pickImage(source: ImageSource.gallery);
    if (x == null) return;
    image.value = File(x.path);
    outputImage.value = null;
  }


  // Future<void> compressImage() async {
  //   if (image.value == null) return;
  //
  //
  //   isProcessing.value = true;
  //
  //
  //   final receivePort = ReceivePort();
  //
  //
  //   await Isolate.spawn(
  //     imageWorker,
  //     {
  //       'sendPort': receivePort.sendPort,
  //       'inputPath': image.value!.path,
  //       'quality': 70,
  //     },
  //   );
  //
  //
  //   final data = await receivePort.first as Map;
  //   isProcessing.value = false;
  //
  //
  //   if (data.containsKey('error')) {
  //     Get.snackbar('Error', data['error']);
  //     return;
  //   }
  //
  //
  //   outputImage.value = File(data['path']);
  // }

  Future<void> compressImage() async {
    if (image.value == null || !await image.value!.exists()) {
      Get.snackbar('Error', 'No image selected');
      return;
    }

    isProcessing.value = true;
    final receivePort = ReceivePort();
    final tempDir = await getTemporaryDirectory();

    try {
      await Isolate.spawn(imageWorker, {
        'sendPort': receivePort.sendPort,
        'inputPath': image.value!.path,
        'tempDirPath': tempDir.path,
        'quality': 70,
      });

      final data = await receivePort.first.timeout(const Duration(seconds: 30));

      if (data is Map && data.containsKey('error')) {
        Get.snackbar('Compression Failed', data['error']);
      } else if (data is Map && data.containsKey('path')) {
        final outputFile = File(data['path']);
        if (await outputFile.exists()) {
          outputImage.value = outputFile;
        } else {
          Get.snackbar('Error', 'Output file not found');
        }
      }
    } on TimeoutException {
      Get.snackbar('Error', 'Compression timed out');
    } catch (e) {
      Get.snackbar('Error', 'Failed to compress: $e');
    } finally {
      receivePort.close();
      isProcessing.value = false;
    }
  }

  // Future<void> saveOutput() async {
  //   if (outputImage.value == null) return;
  //
  //   var status = await Permission.photos.request();
  //   if (status.isDenied || status.isPermanentlyDenied) {
  //     Get.snackbar('Permission Required', 'Please allow photo access to save images');
  //     openAppSettings();
  //     return;
  //   }
  //
  //   final dir = await getApplicationDocumentsDirectory();
  //   final path = '${dir.path}/final_${DateTime.now().millisecondsSinceEpoch}.jpg';
  //   await outputImage.value!.copy(path);
  //
  //
  //   Get.snackbar('Saved', 'Saved to internal storage');
  // }



  // Future<void> saveOutput() async {
  //   if (outputImage.value == null || !await outputImage.value!.exists()) {
  //     Get.snackbar('Error', 'No image to save');
  //     return;
  //   }
  //
  //   // Request permission first (Android 13+ / iOS)
  //   var status = await Permission.photos.request();
  //   if (!status.isGranted) {
  //     Get.snackbar('Permission Denied', 'Cannot save without photo access');
  //     Permission.photos.request();
  //     return;
  //   }
  //
  //   try {
  //     final bytes = await outputImage.value!.readAsBytes();
  //
  //     // This is the CORRECT way in 2025
  //     final result = await FlutterImageGallerySaver.saveImage(
  //
  //       bytes,
  //       // quality: 80,
  //       // name: "compressed_${DateTime.now().millisecondsSinceEpoch}",
  //       // isReturnImagePathOfAndroid: true, // Optional: returns full path on Android
  //     );
  //
  //     // result is usually a bool or Map depending on version
  //     if (result != null && (result is bool && result || result['isSuccess'] == true)) {
  //       Get.snackbar(
  //         'Saved!',
  //         'Image saved to Gallery',
  //         backgroundColor: Colors.green,
  //         colorText: Colors.white,
  //         duration: const Duration(seconds: 3),
  //       );
  //     } else {
  //       Get.snackbar('Failed', 'Could not save image');
  //     }
  //   } catch (e) {
  //     Get.snackbar('Error', 'Save failed: $e');
  //   }
  // }
}