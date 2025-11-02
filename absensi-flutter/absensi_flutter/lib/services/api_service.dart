import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiService {
  static const baseUrl = "http://127.0.0.1:8000/api";

  /// REGISTER KARYAWAN / CEO (Role pilih di UI)
  static Future<Map<String, dynamic>> register({
    required String nik,
    required String nama,
    String? email,
    required String password,
    required String role,
  }) async {
    final url = Uri.parse("$baseUrl/register");

    final res = await http.post(url, body: {
      "nik": nik,
      "nama": nama,
      "email": email ?? "",
      "password": password,
      "role": role
    });

    final data = jsonDecode(res.body);

    if (res.statusCode == 200) {
      return {"success": true, "message": data['message'], "user": data['user'], "qrcode": data['qr_code_url']};
    } else {
      return {"success": false, "message": data['message'] ?? "register gagal"};
    }
  }

  /// LOGIN PAKAI email ATAU nik
  static Future<Map<String, dynamic>> login(String login, String password) async {
    final url = Uri.parse("$baseUrl/login");

    final res = await http.post(url, body: {"login": login, "password": password});
    final data = jsonDecode(res.body);

    if (res.statusCode == 200) {
      return {"success": true, "token": data['token'], "message": data['message'], "user": data['user']};
    } else {
      return {"success": false, "message": data['message'] ?? "Login gagal"};
    }
  }

  /// SCAN QR
  static Future<Map<String, dynamic>> absenScan(String token, String qrcode) async {
    final url = Uri.parse("$baseUrl/absen/scan");
    final res = await http.post(url,
        headers: {"Authorization": "Bearer $token", "Content-Type": "application/json"},
        body: jsonEncode({"qrcode": qrcode}));

    return jsonDecode(res.body);
  }

  /// GET HISTORY ABSEN
  static Future<List<dynamic>> getHistory(String token) async {
    final url = Uri.parse("$baseUrl/absen");
    final res = await http.get(url, headers: {"Authorization": "Bearer $token"});

    if (res.statusCode == 200) {
      return jsonDecode(res.body)['data'];
    } else {
      return [];
    }
  }
    /// GET LIST KARYAWAN (role karyawan saja)
 static Future<List<dynamic>> getEmployees(String token) async {
  final url = Uri.parse("$baseUrl/users");

  final res = await http.get(url, headers: {
    "Authorization": "Bearer $token"
  });

  if (res.statusCode == 200) {
    return jsonDecode(res.body)['data'];
  } else {
    return [];
  }

}
}