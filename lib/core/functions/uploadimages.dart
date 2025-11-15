import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;

Future<String?> uploadToCloudinary(Uint8List imageBytes) async {
  const cloudName = 'dswoxisz4';
  const uploadPreset = 'preset1';
  final url = Uri.parse(
    'https://api.cloudinary.com/v1_1/$cloudName/image/upload',
  );

  final request = http.MultipartRequest('POST', url)
    ..fields['upload_preset'] = uploadPreset
    ..files.add(
      http.MultipartFile.fromBytes(
        'file',
        imageBytes,
        filename: 'Food.jpeg', // الاسم الظاهري للصورة
      ),
    );

  final response = await request.send();

  final responseBody = await response.stream.bytesToString();
  print('Status Code: ${response.statusCode}');
  print('Response Body: $responseBody');

  if (response.statusCode == 200) {
    final data = jsonDecode(responseBody);
    return data['secure_url'];
  } else {
    return null;
  }
}
