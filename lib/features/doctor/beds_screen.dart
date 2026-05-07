import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/doctor_provider.dart';
import '../../models/user_model.dart';
import 'patient_details_screen.dart';
import 'monitor_screen.dart';

class BedsScreen extends StatefulWidget {
  const BedsScreen({super.key});

  @override
  State<BedsScreen> createState() => _BedsScreenState();
}

class _BedsScreenState extends State<BedsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // التأكد من وجود arguments قبل طلب البيانات
      final args = ModalRoute.of(context)!.settings.arguments;
      if (args != null) {
        final String unitName = args as String;
        Provider.of<DoctorProvider>(context, listen: false).fetchBedsByUnit(unitName);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final doctorProvider = Provider.of<DoctorProvider>(context);
    final args = ModalRoute.of(context)!.settings.arguments;
    final String unitName = args != null ? args as String : "";

    return Scaffold(
      backgroundColor: const Color(0xFFEDF3FF),
      body: Column(
        children: [
          _buildHeader(context, unitName, doctorProvider.beds.length),
          Expanded(
            child: doctorProvider.isLoading
                ? const Center(child: CircularProgressIndicator(color: Color(0xFF719EFF)))
                : doctorProvider.beds.isEmpty
                ? const Center(child: Text("No beds found in this unit"))
                : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              itemCount: doctorProvider.beds.length,
              itemBuilder: (context, index) => BedCard(bed: doctorProvider.beds[index]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, String unit, int count) {
    return Container(
      width: double.infinity,
      color: const Color(0xFF719EFF),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
              Expanded(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 48),
                    child: Text(
                      'Unit $unit: $count Beds',
                      style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class BedCard extends StatelessWidget {
  final dynamic bed;
  const BedCard({super.key, required this.bed});

  @override
  Widget build(BuildContext context) {
    final patientData = bed['patient'];

    // تحويل بيانات المريض لموديل UserModel لو السرير مشغول
    final UserModel? patientModel = patientData != null
        ? UserModel.fromJson(patientData)
        : null;

    return GestureDetector(
      onTap: () {
        if (patientModel != null) {
          // التعديل هنا: ننتقل مباشرة ونمرر الـ patientModel
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PatientDetailScreen(patient: patientModel),
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("This bed is currently empty"))
          );
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFF719EFF), width: 2.0),
        ),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
              child: SizedBox(
                  height: 120,
                  child: MonitorScreen(
                    // التعديل هنا: بنمرر المريض بالكامل للمونيتور
                    // لو السرير فاضي بنبعت كائن UserModel فاضي عشان ميحصلش Error
                    patient: patientModel ?? UserModel(userName: "Empty"),
                  )
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(child: _infoText('Bed No: ', '${bed['bedNumber']}')),
                      Expanded(child: _infoText('Patient: ', patientModel?.userName ?? 'Empty')),
                    ],
                  ),
                  const Divider(height: 16),
                  Row(
                    children: [
                      Expanded(child: _infoText('Status: ', (bed['isOccupied'] ?? false) ? 'Occupied' : 'Available')),
                      Expanded(child: _infoText('Role: ', patientModel != null ? 'Patient' : '-')),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoText(String label, String value) {
    return RichText(
      text: TextSpan(
        style: const TextStyle(fontSize: 14, color: Colors.black),
        children: [
          TextSpan(text: label, style: const TextStyle(color: Color(0xFF626262), fontWeight: FontWeight.w500)),
          TextSpan(text: value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}