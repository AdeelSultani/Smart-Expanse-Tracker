import 'package:image_picker/image_picker.dart';
import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';

class ImagePick{
Future<File?> pickImage() async {
  final picker = ImagePicker();

  final pickedFile = await picker.pickImage(
    source: ImageSource.gallery,
    imageQuality: 70, // compress
  );

  if (pickedFile != null) {
    return File(pickedFile.path);
  }
  return null;
}


Future<String> saveImageLocally(File image) async {
  final directory = await getApplicationDocumentsDirectory();

  final fileName = '${DateTime.now().millisecondsSinceEpoch}.png';

  final newPath = join(directory.path, fileName);

  final newImage = await image.copy(newPath);

  return newImage.path; // 👈 yeh path SQLite mein store hoga
}
}