import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  // استبدلي هذا بالرابط الخاص بالباك إيند (مثلاً IP الجهاز أو رابط السيرفر)
  static const String baseUrl = "http://medmonitor.runasp.net";
  // وظيفة للحصول على الـ Token المخزن بعد تسجيل الدخول
  static Future<Map<String, String>> _getHeaders() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('auth_token') ?? '';
    return {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
  }

  // ── Users & Profile ──
  static Future<Map<String, dynamic>?> getUserProfile(String userId) async {
    final response = await http.post(
      Uri.parse('$baseUrl/Users/GetUserById?UserId=$userId'),
      headers: await _getHeaders(),
    );
    if (response.statusCode == 200) return jsonDecode(response.body);
    return null;
  }

  // ── Beds (Units) ──
  static Future<List<dynamic>> getAllBeds() async {
    final response = await http.get(
      Uri.parse('$baseUrl/Bed/GetAll'),
      headers: await _getHeaders(),
    );
    if (response.statusCode == 200) return jsonDecode(response.body);
    return [];
  }

  // ── Tasks ──
  static Future<List<dynamic>> getAllTasks() async {
    final response = await http.get(
      Uri.parse('$baseUrl/Task/GetAll'),
      headers: await _getHeaders(),
    );
    if (response.statusCode == 200) return jsonDecode(response.body);
    return [];
  }

  // ── Admission Requests ──
  static Future<List<dynamic>> getPendingRequests() async {
    final response = await http.get(
      Uri.parse('$baseUrl/AdmissionRequest/GetPending'),
      headers: await _getHeaders(),
    );
    if (response.statusCode == 200) return jsonDecode(response.body);
    return [];
  }
}