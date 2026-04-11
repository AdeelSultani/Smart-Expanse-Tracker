import 'dart:io';
import 'package:flutter/material.dart';
import 'package:smart_expnase_tracker/database/imagepick.dart';

class ImageProviderModel with ChangeNotifier {
  final ImagePick _imageService = ImagePick();

  File? _selectedImage;
  String? _imagePath;

  File? get selectedImage => _selectedImage;
  String? get imagePath => _imagePath;

  // 📸 Pick + Save Image
  Future<void> pickAndSaveImage() async {
    File? image = await _imageService.pickImage();

    if (image != null) {
      String path = await _imageService.saveImageLocally(image);

      _selectedImage = image;
      _imagePath = path;

      notifyListeners(); // 👈 UI update
    }
  }

  // ❌ Clear image
  void clearImage() {
    _selectedImage = null;
    _imagePath = null;
    notifyListeners();
  }
}