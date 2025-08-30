import 'package:astroyoni/views/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
// import 'package:image_cropper/image_cropper.dart';

class ImagePickerController extends GetxController {
  RxString imagePath = ''.obs;
 
  final ImagePicker _picker = ImagePicker();
  RxString tounamentImage = "".obs;

  Future<void> pickImageFromCamera() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.camera);
    if (image != null) {
      cropImage(image.path);
    }
  }

  Future<void> pickImageFromGallery() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      cropImage(image.path );
    }
  }

  Future<String?> getImageFromGallery() async {
  final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
  if (image != null) {
    return image.path;
  }
  return null;
}
  
  Future<String?> getImageFromCamera({bool isTournament = false}) async {
  final XFile? image = await _picker.pickImage(source: ImageSource.camera);
  if (image != null) {
    return cropImage(image.path);
  }
  return null;
}


  Future<String> cropImage(String path ) async {
    // CroppedFile? croppedFile = await ImageCropper().cropImage(
    //   sourcePath: path,
    //   // aspectRatioPresets: [
    //   //   CropAspectRatioPreset.square,
    //   //   CropAspectRatioPreset.ratio3x2,
    //   //   CropAspectRatioPreset.original,
    //   //   CropAspectRatioPreset.ratio4x3,
    //   //   CropAspectRatioPreset.ratio16x9
    //   // ],
    //   uiSettings: [
    //     AndroidUiSettings(
    //         toolbarTitle: 'Crop Image',
    //         toolbarColor: AppTheme.primaryColor,
    //         toolbarWidgetColor: Colors.white,
    //         initAspectRatio: CropAspectRatioPreset.original,
    //         lockAspectRatio: false),
    //         IOSUiSettings(
    //           title: 'Cropper',
    //         ),
    //      ],
    // );

    // if (croppedFile != null) {
    //     imagePath.value = croppedFile.path;
    // }
    return imagePath.value;
  }

  RxList<String> selectedImages = <String>[].obs;

  Future<void> getMultipleImages() async {
    final pickedFiles = await ImagePicker().pickMultiImage();
    if (pickedFiles.isNotEmpty) {
      selectedImages.value = pickedFiles.map((file) => file.path).toList();
      print("images = ${selectedImages}");
    }
  }

  void removeImage(int index) {
    selectedImages.removeAt(index);
  }

  void clearAll() {
    selectedImages.clear();
  }


}
