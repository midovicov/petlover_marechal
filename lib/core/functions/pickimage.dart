import 'package:file_picker/file_picker.dart';

Future<void> pickImage(dynamic imageBytes, Function update) async {
  final result = await FilePicker.platform.pickFiles(
    type: FileType.image,
    withData: true,
  );
  if (result != null && result.files.single.bytes != null) {
    imageBytes = result.files.single.bytes;
    update();
  }
}
