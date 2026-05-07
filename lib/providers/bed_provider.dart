import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/user_model.dart'; // تأكدي من وجود موديل اليوزر

class DoctorProvider with ChangeNotifier {
  // الرابط الأساسي من الـ Swagger اللي بعتيه
  final String baseUrl = "https://medmonitor2-47.runasp.net/api";

  List<dynamic> _beds = [];
  bool _isLoading = false;

  List<dynamic> get beds => _beds;
  bool get isLoading => _isLoading;

  /// دالة جلب السراير من الباك إيند
  /// بكلم الـ Endpoint: /Bed/GetAll
  Future<void> fetchBedsByUnit(String unitName) async {
    _isLoading = true;
    _beds = []; // تصفير القائمة القديمة قبل التحميل الجديد
    notifyListeners();

    try {
      final response = await http.get(
        Uri.parse('$baseUrl/Bed/GetAll'),
        headers: {"Accept": "application/json"},
      );

      if (response.statusCode == 200) {
        List<dynamic> allBeds = json.decode(response.body);

        // فلترة السراير بناءً على رقم السرير أو الوحدة
        // هنا بنفترض إن رقم السرير بيبدأ برقم الوحدة (مثلاً سرير 101 في وحدة 1)
        _beds = allBeds.where((bed) {
          String bedNum = bed['bedNumber'].toString();
          return bedNum.startsWith(unitName);
        }).toList();

        debugPrint("Successfully fetched ${_beds.length} beds for unit $unitName");
      } else {
        debugPrint("Server Error: ${response.statusCode}");
      }
    } catch (e) {
      debugPrint("Connection Error: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// دالة اختيارية لو حابة تعملي Refresh لسرير معين
  Future<void> refreshBedStatus(int bedId) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/Bed/GetById?id=$bedId'));
      if (response.statusCode == 200) {
        var updatedBed = json.decode(response.body);
        int index = _beds.indexWhere((b) => b['id'] == bedId);
        if (index != -1) {
          _beds[index] = updatedBed;
          notifyListeners();
        }
      }
    } catch (e) {
      debugPrint("Error updating bed: $e");
    }
  }
}