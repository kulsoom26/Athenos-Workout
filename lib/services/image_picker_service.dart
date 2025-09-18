import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../utils/app_colors.dart';

class ImagePickerService {
  final ImagePicker _picker = ImagePicker();

  Future<String?> pickImageFromCamera() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.camera);
      if (image != null) {
        return image.path;
      }
      return null;
    } catch (e) {
      Get.snackbar("Error!","Error picking image from camera: $e", backgroundColor: kPrimaryColor, colorText: kWhiteColor);
      return null; 
    }
  }
  Future<String?> pickImageFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        return image.path; 
      }
      return null; 
    } catch (e) {
      Get.snackbar("Error!","Error picking image from gallery: $e", backgroundColor: kPrimaryColor, colorText: kWhiteColor);
      return null; 
    }
  }
}
