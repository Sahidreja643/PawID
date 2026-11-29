
import 'package:image_picker/image_picker.dart';

class ImageService {
  ImageService._();

  static final ImagePicker _picker = ImagePicker();

  /// Selects a cat photo from the phone gallery.
  static Future<XFile?> pickFromGallery() async {
    return await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
      maxWidth: 1600,
      maxHeight: 1600,
    );
  }

  /// Takes a new cat photo using the phone camera.
  static Future<XFile?> takePhoto() async {
    return await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 85,
      maxWidth: 1600,
      maxHeight: 1600,
    );
  }
}
