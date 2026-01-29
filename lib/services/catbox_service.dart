import 'dart:io';
import 'package:http/http.dart' as http;

class CatboxService {
  static const String _apiUrl = "https://catbox.moe/user/api.php";

  static Future<String?> uploadImage(File file) async {
    try {
      var request = http.MultipartRequest('POST', Uri.parse(_apiUrl));
      request.fields['reqtype'] = 'fileupload';
      request.files.add(await http.MultipartFile.fromPath('fileToUpload', file.path));

      var response = await request.send();
      if (response.statusCode == 200) {
        final url = await response.stream.bytesToString();
        return url.trim();
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}