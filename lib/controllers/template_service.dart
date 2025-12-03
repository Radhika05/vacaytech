import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/template_metadata_model.dart';

class TemplateService {

  static const String url =
      "http://216.48.180.46:9998/tripplannerB2B/planB2B/itineraryTemplates/v2/metadata";

  /// ✅ Temporary hardcoded token (for now)
  static const String _token =
      "eyJhbGciOiJIUzI1NiJ9.eyJpYXQiOjE3NjMxOTIxNjUsInN1YiI6Inphbmp1cm5lYW51akBnbWFpbC5jb20iLCJpc3MiOiJWb3lhemVyIn0.vwrCmeCuSWNeNyub2GIALTudVjqNoSeV-srKzmqHV74";

  static Future<List<TemplateItem>> fetchTemplates() async {

    print("📡 Hitting Template API: $url");
    print("🔐 Using Token: $_token");

    final response = await http.get(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $_token",
      },
    );

    print("✅ Status Code: ${response.statusCode}");
    print("📦 Raw Response: ${response.body}");

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final result = TemplateMetadataResponse.fromJson(data);

      print("🎯 Templates Count: ${result.templates.length}");
      return result.templates;
    } else {
      print("❌ API Error: ${response.statusCode}");
      print("❌ Error Body: ${response.body}");
      throw Exception("Failed to load templates");
    }
  }
}
