import 'package:flutter/material.dart';
import '../../models/user_model.dart'; // تأكدي من المسار الصحيح للـ UserModel

class PersonalDataScreen extends StatefulWidget {
  // ✅ التعديل: استلام UserModel بدلاً من AdmissionRequest
  final UserModel patient;

  const PersonalDataScreen({super.key, required this.patient});

  @override
  State<PersonalDataScreen> createState() => _PersonalDataScreenState();
}

class _PersonalDataScreenState extends State<PersonalDataScreen> {
  // تعريف الـ Controllers
  late TextEditingController _nameController;
  late TextEditingController _idController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _specializationController;

  static const Color _primaryBlue = Color(0xFF719EFF);
  static const Color _bgColor = Color(0xFFEDF3FF);
  static const Color _textColor = Color(0xFF2E55A7);

  @override
  void initState() {
    super.initState();
    // ✅ تعبئة البيانات من كائن الـ patient الحقيقي
    _nameController = TextEditingController(text: widget.patient.userName ?? "");
    _idController = TextEditingController(text: widget.patient.id ?? "");
    _emailController = TextEditingController(text: widget.patient.email ?? "");
    _phoneController = TextEditingController(text: widget.patient.phoneNumber ?? "");
    _specializationController = TextEditingController(text: widget.patient.specialization ?? "N/A");
  }

  @override
  void dispose() {
    _nameController.dispose();
    _idController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _specializationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,
      body: Column(children: [
        _buildHeader(context),
        Expanded(
            child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildField(
                          label: 'Full Name',
                          controller: _nameController,
                          keyboardType: TextInputType.name),
                      _buildField(
                          label: 'Patient ID',
                          controller: _idController,
                          keyboardType: TextInputType.text),
                      _buildField(
                          label: 'Email Address',
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress),
                      _buildField(
                          label: 'Phone Number',
                          controller: _phoneController,
                          keyboardType: TextInputType.phone),
                      _buildField(
                          label: 'Specialization / Case',
                          controller: _specializationController,
                          isLast: true),

                      const SizedBox(height: 20),
                      // زرار اختياري لو حابة تخلي البيانات للقراءة فقط
                      const Center(
                        child: Text(
                          "Note: Some data is managed by administration.",
                          style: TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                      )
                    ]))),
      ]),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
        color: _primaryBlue,
        child: SafeArea(
            bottom: false,
            child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                child: Row(children: [
                  GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(Icons.arrow_back,
                          color: Colors.white, size: 24)),
                  const Expanded(
                      child: Text('Personal Data',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.w700))),
                  const SizedBox(width: 24),
                ]))));
  }

  Widget _buildField(
      {required String label,
        required TextEditingController controller,
        TextInputType keyboardType = TextInputType.text,
        bool isLast = false}) {
    return Padding(
        padding: EdgeInsets.only(bottom: isLast ? 0 : 6),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label,
              style: const TextStyle(
                  color: _textColor,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          TextField(
              controller: controller,
              readOnly: true, // جعلها للقراءة فقط بما أن الدكتور يشاهد بيانات المريض
              keyboardType: keyboardType,
              decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide:
                      const BorderSide(color: _primaryBlue, width: 1.5)),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide:
                      const BorderSide(color: _textColor, width: 2)))),
          const SizedBox(height: 10),
        ]));
  }
}