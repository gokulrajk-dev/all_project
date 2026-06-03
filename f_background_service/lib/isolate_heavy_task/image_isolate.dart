// // lib/isolate_workers/image_worker.dart
// import 'dart:io';
// import 'dart:isolate';
// import 'package:image/image.dart' as img;
// import 'package:path_provider/path_provider.dart';
//
// /// Message sent to the isolate:
// /// {
// ///   'sendPort': SendPort,
// ///   'inputPath': String,
// ///   'quality': int (1-100)
// /// }
// ///
// /// The isolate writes processed file to temp and sends back outputPath string.
// void isolateImageWorker(Map<String, dynamic> message) async {
//   final SendPort sendPort = message['sendPort'];
//   final String inputPath = message['inputPath'];
//   final int quality = message['quality'] ?? 80;
//
//   try {
//     final inputFile = File(inputPath);
//     final bytes = await inputFile.readAsBytes();
//
//     final decoded = img.decodeImage(bytes);
//     if (decoded == null) {
//       sendPort.send({'error': 'Failed to decode image'});
//       return;
//     }
//
//     // Example processing: resize to max width 1024 and compress
//     final maxWidth = 1024;
//     img.Image processed = decoded;
//     if (decoded.width > maxWidth) {
//       final height = (decoded.height * maxWidth / decoded.width).round();
//       processed = img.copyResize(decoded, width: maxWidth, height: height);
//     }
//
//     // (You can add other filters here: grayscale, blur, sharpen, etc.)
//     // Example grayscale (uncomment to use):
//     // processed = img.grayscale(processed);
//
//     final compressedBytes = img.encodeJpg(processed, quality: quality);
//
//     final tempDir = await getTemporaryDirectory();
//     final outPath = '${tempDir.path}/processed_${DateTime.now().millisecondsSinceEpoch}.jpg';
//     final outFile = File(outPath);
//     await outFile.writeAsBytes(compressedBytes);
//
//     sendPort.send({'path': outPath});
//   } catch (e) {
//     sendPort.send({'error': e.toString()});
//   }
// }

//
// // lib/isolate_workers/image_worker.dart
// import 'dart:io';
// import 'dart:isolate';
// import 'package:image/image.dart' as img;
// import 'package:path_provider/path_provider.dart';
//
// /// This function runs inside a BACKGROUND ISOLATE.
// /// It receives:
// /// - input image path
// /// - quality
// /// - sendPort to send result back
//
// void isolateImageWorker(Map message) async {
//   final SendPort sendPort = message['sendPort'];
//   final String inputPath = message['inputPath'];
//   final int quality = message['quality'];
//
//   try {
//     final File inputFile = File(inputPath);
//
//     // Read file bytes
//     final bytes = await inputFile.readAsBytes();
//
//     // Decode image in memory
//     final img.Image? decodedImage = img.decodeImage(bytes);
//     if (decodedImage == null) {
//       sendPort.send({'error': 'Failed to decode image'});
//       return;
//     }
//
//     // Compress image (quality 1-100)
//     final compressedBytes = img.encodeJpg(decodedImage, quality: quality);
//
//     // Save compressed image to app temp folder
//     final tempDir = await getTemporaryDirectory();
//     final outPath =
//         '${tempDir.path}/compressed_${DateTime.now().millisecondsSinceEpoch}.jpg';
//
//     final File outFile = File(outPath);
//     await outFile.writeAsBytes(compressedBytes);
//
//     // Send file path back to UI isolate
//     sendPort.send({'path': outPath});
//   } catch (e) {
//     sendPort.send({'error': e.toString()});
//   }
// }


// ----------------------------------------------------------
// lib/isolate_workers/image_worker.dart
import 'dart:io';
import 'dart:isolate';
import 'package:image/image.dart' as img;


// void imageWorker(Map<String, dynamic> msg) async {
//   final SendPort sendPort = msg['sendPort'];
//   final String inputPath = msg['inputPath'];
//   final int quality = msg['quality'] ?? 70;
//
//
//   try {
//     final file = File(inputPath);
//     final bytes = await file.readAsBytes();
//
//
//     final decoded = img.decodeImage(bytes);
//     if (decoded == null) {
//       sendPort.send({'error': 'Failed to decode image'});
//       return;
//     }
//
//
// // Resize + compress
//     final resized = img.copyResize(decoded, width: 1024);
//     final compressedBytes = img.encodeJpg(resized, quality: quality);
//
//
//     final tmp = await getTemporaryDirectory();
//     final outPath = '${tmp.path}/compressed_${DateTime.now().millisecondsSinceEpoch}.jpg';
//
//
//     final outFile = File(outPath);
//     await outFile.writeAsBytes(compressedBytes);
//
//
//     sendPort.send({'path': outPath});
//   } catch (e) {
//     sendPort.send({'error': e.toString()});
//   }
// }

void imageWorker(Map<String, dynamic> msg) async {
  final SendPort sendPort = msg['sendPort'];
  final String inputPath = msg['inputPath'];
  final String tempDirPath = msg['tempDirPath']; // Add this
  final int quality = msg['quality'] ?? 70;

  try {
    final file = File(inputPath);
    if (!await file.exists()) {
      sendPort.send({'error': 'File not found'});
      return;
    }

    final bytes = await file.readAsBytes();
    final decoded = img.decodeImage(bytes);
    if (decoded == null) {
      sendPort.send({'error': 'Failed to decode image'});
      return;
    }

    final resized = img.copyResize(decoded, width: 1024);
    final compressedBytes = img.encodeJpg(resized, quality: quality);

    final outPath = '$tempDirPath/compressed_${DateTime.now().millisecondsSinceEpoch}.jpg';
    final outFile = File(outPath);
    await outFile.writeAsBytes(compressedBytes);

    sendPort.send({'path': outPath});
  } catch (e) {
    sendPort.send({'error': e.toString()});
  }
}