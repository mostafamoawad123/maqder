import 'dart:typed_data';

import 'package:image_picker/image_picker.dart';

/// Opens the phone's photo picker and returns the chosen picture, shrunk to a
/// 320 pixel square, or null when nothing was chosen.
Future<Uint8List?> pickProfilePhoto() async {
  final XFile? picked = await ImagePicker().pickImage(
    source: ImageSource.gallery,
    maxWidth: 320,
    maxHeight: 320,
    imageQuality: 82,
  );
  if (picked == null) {
    return null;
  }
  final Uint8List bytes = await picked.readAsBytes();
  return bytes.isEmpty ? null : bytes;
}
