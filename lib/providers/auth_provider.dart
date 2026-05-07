import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider with ChangeNotifier {
  String? _token;
  String? _role;
  String? _userName;

  String? get role => _role;
  String? get token => _token;
  String? get userName => _userName;

  // ✅ الرابط الصحيح (لاحظي كلمة Contoller كما هي في السيرفر)
  final String baseUrl = "https://medmonitor2-47.runasp.net/api/LoginContoller";

  // 1. تسجيل الدخول (تم التعديل لاستقبال username بدلاً من email)
  Future<bool> login({required String username, required String password}) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/login'),
        headers: {"Content-Type": "application/json"},
        body: json.encode({
          "userName": username, // 🔹 تم التغيير لـ userName لتتوافق مع الشاشة والباك إيند
          "password": password,
        }),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);

        // استخراج البيانات من حقل 'data' إذا كان موجوداً
        final userData = responseData['data'] ?? responseData;

        _token = userData['token'];
        _userName = userData['userName'];

        /// 🔹 تحديد الـ Role بناءً على القيمة القادمة من السيرفر
        var rawRole = userData['role'];
        if (rawRole == 1) {
          _role = "admin";
        } else if (rawRole == 2) {
          _role = "doctor";
        } else if (rawRole == 3) {
          _role = "nurse";
        } else {
          _role = "doctor"; // القيمة الافتراضية
        }

        // حفظ البيانات محلياً
        final prefs = await SharedPreferences.getInstance();
        if (_token != null) await prefs.setString('token', _token!);
        if (_role != null) await prefs.setString('role', _role!);

        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      debugPrint("Login Error: $e");
      return false;
    }
  }

  // 2. التسجيل
  Future<bool> register({
    required String username,
    required String email,
    required String phone,
    required String password,
    required String role,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/Register'),
        headers: {"Content-Type": "application/json"},
        body: json.encode({
          "fullName": username,
          "email": email,
          "phoneNumber": phone,
          "password": password,
          "role": role,
          "agreeingToTheTrems": true,
          "agreeingToThePrivacyPolicy": true,
        }),
      );
      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      return false;
    }
  }

  // 3. نسيان كلمة السر (تحتاج إيميل لأن الربط غالباً عبر البريد)
  Future<bool> forgetPassword(String email) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/ForgetPasswordByEmail?email=$email'),
      );
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  // 4. إعادة تعيين كلمة السر
  Future<bool> resetPassword({
    required String email,
    required String newPassword,
    required String confirmPassword,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/ChangePasswordNotToken'),
        headers: {"Content-Type": "application/json"},
        body: json.encode({
          "email": email,
          "newPassword": newPassword,
          "confirmPassword": confirmPassword,
        }),
      );
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  // 5. التحقق من الـ OTP
  Future<bool> verifyOtp({required String email, required String otpCode}) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/OtpByEmail?email=$email&otp=$otpCode'),
      );
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  void logout() async {
    _token = null;
    _role = null;
    _userName = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    notifyListeners();
  }
}