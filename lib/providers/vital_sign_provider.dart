import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/vital_sign_model.dart';

class VitalSignProvider with ChangeNotifier {
  final String baseUrl = "https://medmonitor2-47.runasp.net/api/VitalSign";

  List<VitalSignModel> _allSigns = [];
  bool _isLoading = false;

  List<VitalSignModel> get allSigns => _allSigns;
  bool get isLoading => _isLoading;

  // جلب البيانات من الـ API: GET /VitalSign/GetByPatient?patientId=...
  Future<void> fetchPatientSigns(String patientId) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await http.get(
        Uri.parse('$baseUrl/GetByPatient?patientId=$patientId'),
      );

      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        _allSigns = data.map((item) => VitalSignModel.fromJson(item)).toList();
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

  // إضافة بيانات جديدة: POST /VitalSign/Add
  Future<bool> addVitalSign(VitalSignModel sign) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/Add'),
        headers: {"Content-Type": "application/json"},
        body: json.encode(sign.toJson()),
      );

      if (response.statusCode == 200) {
        _allSigns.add(sign);
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }
}