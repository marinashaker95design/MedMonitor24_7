import 'package:flutter/material.dart';
import '../../models/user_model.dart';
import '../../features/doctor/monitor_screen.dart'; // تأكدي إن الاسم هنا مطابق للملف الموحد
import '../../features/doctor/chat_screen.dart';
import '../../features/doctor/patient_reports_screen.dart';
import '../../features/doctor/personal_data_screen.dart';
import '../../features/doctor/tasks.dart';
import '../../features/doctor/vital_signs_screen.dart';

class PatientDetailScreen extends StatelessWidget {
  final UserModel patient;

  const PatientDetailScreen({super.key, required this.patient});

  static const Color _primaryBlue = Color(0xFF719EFF);
  static const Color _cardBgColor = Color(0xFFCADBFF);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEDF3FF),
      body: Column(
        children: [
          _buildHeader(context),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _buildMonitorCard(),
                  const SizedBox(height: 40),
                  _buildMenuGrid(context),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: _primaryBlue,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(25),
          bottomRight: Radius.circular(25),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
          child: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
                onPressed: () => Navigator.pop(context),
              ),
              Expanded(
                child: Center(
                  child: Text(
                    patient.userName ?? "Unknown Patient", // تأمين ضد الـ Null
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.chat_bubble_outline, color: Colors.white, size: 26),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ChatScreen()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMonitorCard() {
    return Container(
      height: 190,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: MonitorScreen(
          // تعديل: بنمرر كائن المريض بالكامل للمونيتور زي ما عملنا في الـ Constructor الجديد
          patient: patient,
        ),
      ),
    );
  }

  Widget _buildMenuGrid(BuildContext context) {
    final List<Map<String, dynamic>> menuItems = [
      {
        'label': 'Personal data',
        'img': 'assets/personal data (1).png',
        'onTap': () => Navigator.push(
          context,
          MaterialPageRoute(
            // تأكدي إن صفحة البيانات الشخصية متعدلة تستقبل UserModel
            builder: (context) => PersonalDataScreen(patient: patient),
          ),
        ),
      },
      {
        'label': 'Vital signs',
        'img': 'assets/vital signs (1).png',
        'onTap': () => Navigator.pushNamed(
          context,
          '/vital_signs',
          arguments: patient.id,
        ),
      },
      {
        'label': 'Patient Reports',
        'img': 'assets/patient reports(1).png',
        'onTap': () => Navigator.pushNamed(context, '/reports', arguments: patient.id),
      },
      {
        'label': 'Tasks',
        'img': 'assets/tasks (1).png',
        'onTap': () => Navigator.pushNamed(
            context,
            '/tasks',
            arguments: patient.id
        ),
      },
    ];

    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      childAspectRatio: 0.85,
      children: menuItems.map((item) {
        return GestureDetector(
          onTap: item['onTap'],
          child: Container(
            decoration: BoxDecoration(
              color: _cardBgColor,
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    flex: 5,
                    child: Image.asset(item['img'], fit: BoxFit.contain),
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    flex: 2,
                    child: Text(
                      item['label'],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Color(0xFF2E55A7),
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}