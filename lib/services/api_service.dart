import 'dart:convert';

import '../models/resume.dart';
import 'package:http/http.dart' as http;

class APiService {
  static Future<Resume> fetchResume(String name) async {
    final url = Uri.parse(
        "https://expressjs-api-resume-random.onrender.com/resume?name=$name");

    final res = await http.get(url);

    if(res.statusCode == 200 ) {
      return Resume.fromJson(jsonDecode(res.body));
    } else {
      throw Exception("Failed to load Resume");
    }
  }
}
