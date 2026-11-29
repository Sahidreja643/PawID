
import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';

class StorageService {
  final FirebaseStorage _storage =
      FirebaseStorage.instance;

  Future<String> uploadCatPhoto({
    required XFile image,
    required String catId,
  }) async {
    final file = File(image.path);

    if (!await file.exists()) {
      throw Exception('Selected image file does not exist.');
    }

    final reference = _storage
        .ref()
        .child('cat_photos')
        .child('$catId.jpg');

    final metadata = SettableMetadata(
      contentType: 'image/jpeg',
    );

    final uploadTask = await reference.putFile(
      file,
      metadata,
    );

    return await uploadTask.ref.getDownloadURL();
  }

  Future<void> deleteCatPhoto(String catId) async {
    final reference = _storage
        .ref()
        .child('cat_photos')
        .child('$catId.jpg');

    await reference.delete();
  }
}
