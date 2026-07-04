import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Picks an image from the gallery and copies it into the app's documents
/// directory so the path stays valid across app restarts. Returns the saved
/// absolute path, or null if the user cancels.
class ImageHelper {
  static final ImagePicker _picker = ImagePicker();

  static Future<String?> pickAndSave() async {
    final XFile? picked = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 70,
      maxWidth: 800,
    );
    if (picked == null) return null;

    final dir = await getApplicationDocumentsDirectory();
    final fileName = "profile_${DateTime.now().microsecondsSinceEpoch}${p.extension(picked.path)}";
    final savedPath = p.join(dir.path, fileName);
    await File(picked.path).copy(savedPath);
    return savedPath;
  }
}
