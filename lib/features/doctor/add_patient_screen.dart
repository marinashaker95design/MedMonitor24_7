import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'user_profile.dart'; // تأكدي من استيراد ملف اليوزر

class AddPatientScreen extends StatefulWidget {
  // ✅ إضافة الحقول المطلوبة لحل أيرور الـ main.dart
  final UserProfile user;
  final Function(UserProfile) onUpdate;

  const AddPatientScreen({
    super.key,
    required this.user,
    required this.onUpdate,
  });

  @override
  State<AddPatientScreen> createState() => _AddPatientScreenState();
}

class _AddPatientScreenState extends State<AddPatientScreen> {
  final nameController = TextEditingController();
  final ageController = TextEditingController();
  final diagnosisController = TextEditingController(); // تم تغييره ليناسب الباك إيند
  final historyController = TextEditingController(); // تم تغييره ليناسب الباك إيند

  String gender = "Male";
  bool isLoading = false;

  // ✅ استخدام رابط الباك إيند الحقيقي بتاعك
  final String apiUrl = "http://medmonitor.runasp.net/AdmissionRequest/Create";

  Future<void> sendPatientRequest() async {
    if (nameController.text.isEmpty || ageController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill name and age")),
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          // الحقول دي بناءً على AdmissionRequestDto في الـ C#
          "patientName": nameController.text,
          "age": int.tryParse(ageController.text) ?? 0,
          "doctorId": widget.user.name, // أو Id الدكتور لو متاح
          "diagnosis": diagnosisController.text,
          "medicalHistory": historyController.text,
          "status": 0, // Pending
        }),
      );

      if (!mounted) return;

      if (response.statusCode == 200 || response.statusCode == 201) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Request Sent Successfully!")),
        );
        Navigator.pop(context); // العودة للهوم بعد النجاح
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Failed: ${response.body}")),
        );
      }
    } catch (e) {
      print("Error: $e");
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffE9EEF6),
      appBar: AppBar(
        backgroundColor: const Color(0xff6D8FEF),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: const Text(
          "Add patient",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildField("Patient Name", nameController),
            buildField("Age", ageController, isNumber: true),
            buildField("Medical History", historyController),
            buildField("Diagnosis", diagnosisController),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff6D8FEF),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                onPressed: isLoading ? null : sendPatientRequest,
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                  "Send Request",
                  style: TextStyle(fontSize: 17, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildField(String title, TextEditingController controller, {bool isNumber = false}) {
    return Padding(
      padding: const EdgeInsets.only(top: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xff2F4F9F))),
          const SizedBox(height: 8),
          TextField(
            controller: controller,
            keyboardType: isNumber ? TextInputType.number : TextInputType.text,
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: const BorderSide(color: Color(0xff6D8FEF))),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: const BorderSide(color: Color(0xff6D8FEF))),
            ),
          ),
        ],
      ),
    );
  }
}