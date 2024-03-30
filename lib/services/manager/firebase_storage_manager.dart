import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';

class FirebaseStorageManager {
  static final storageRef = FirebaseStorage.instance.ref();

  static Future<String> uploadFile(String directoryToStoreInFirebaseStorage,
      String fileName, String filePath) async {
    final dirRef = storageRef.child(directoryToStoreInFirebaseStorage);
    final fileRefToUpload = dirRef.child(fileName);
    await fileRefToUpload.putFile(File(filePath));
    return await fileRefToUpload.getDownloadURL();
  }
  
}
