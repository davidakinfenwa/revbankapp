import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'dart:io';


class FilePickerUtils {
  /// Pick a single image
  static Future<File?> pickSingleImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    return image != null ? File(image.path) : null;
  }

  /// Pick a single file
  static Future<File?> pickSingleFile() async {
    final FilePickerResult? result = await FilePicker.platform.pickFiles();
    return result != null ? File(result.files.single.path!) : null;
  }

  /// Pick multiple images
  static Future<List<File>> pickMultipleImages() async {
    final ImagePicker picker = ImagePicker();
    final List<XFile>? images = await picker.pickMultiImage();
    return images != null ? images.map((image) => File(image.path)).toList() : [];
  }

  /// Pick multiple files
  static Future<List<File>> pickMultipleFiles() async {
    final FilePickerResult? result = await FilePicker.platform.pickFiles(allowMultiple: true);
    return result != null ? result.paths.map((path) => File(path!)).toList() : [];
  }

  /// Pick either image or file
  static Future<File?> pickImageOrFile(BuildContext context) async {
    final String? choice = await showModalBottomSheet<String>(
      context: context,
      builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.image),
              title: Text("Pick Image"),
              onTap: () => Navigator.pop(context, "image"),
            ),
            ListTile(
              leading: Icon(Icons.file_copy),
              title: Text("Pick File"),
              onTap: () => Navigator.pop(context, "file"),
            ),
          ],
        );
      },
    );

    if (choice == "image") {
      return pickSingleImage();
    } else if (choice == "file") {
      return pickSingleFile();
    }
    return null;
  }





  // static Future<void> handleImages({
  //   required ImageSource source,
  //   required List<File> imageFiles,
  //   required List<File> resizedImages,
  //   int quality = 85,
  // }) async {
  //   try {
  //     // Pick multiple images
  //     List<XFile>? result = await ImagePicker().pickMultiImage();
  //     if (result == null || result.isEmpty) {
  //       throw Exception("No images selected");
  //     }

  //     // Convert to File and resize concurrently
  //     List<File> pickedFiles = result.map((image) => File(image.path)).toList();
  //     List<File> resizedFiles = await Future.wait(
  //       pickedFiles.map((file) => _resizeImage(file, quality: quality)),
  //     );

  //     imageFiles.addAll(pickedFiles);
  //     resizedImages.addAll(resizedFiles);

  //     print("Images processed successfully!");
  //   } catch (e) {
  //     print("Error handling images: $e");
  //   }
  // }

 
}
