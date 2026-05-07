import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class DoctorProvider with ChangeNotifier {
  final String baseUrl = "https://medmonitor2-47.runasp.net/api";
  List<dynamic> _beds = [];
  bool _isLoading = false;

  List<dynamic> get beds => _beds;
  bool get isLoading => _isLoading;

  // دالة جلب السراير من الباك إيند (GET /Bed/GetAll)
  Future<void> fetchBedsByUnit(String unitName) async {
    _isLoading = true;
    notifyListeners();
    try {
      final response = await http.get(Uri.parse('$baseUrl/Bed/GetAll'));
      if (response.statusCode == 200) {
        List<dynamic> allBeds = json.decode(response.body);
        // فلترة السراير بناءً على الوحدة (Unit) المختارة
        _beds = allBeds.where((bed) =>
            bed['bedNumber'].toString().startsWith(unitName)).toList();
      }
    } catch (e) {
      print("Error fetching beds: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}