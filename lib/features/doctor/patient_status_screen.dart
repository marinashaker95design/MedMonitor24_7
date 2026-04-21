import 'package:flutter/material.dart';

class PatientStatusScreen extends StatelessWidget {
  final String status; // 'stable', 'warning', 'critical'

  const PatientStatusScreen({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    // تحديد البيانات بناءً على الحالة
    Color themeColor;
    String title;
    String message;
    IconData icon;

    if (status == 'stable') {
      themeColor = Colors.green;
      title = "Stable Case";
      message = "Patient condition is normal and stable.";
      icon = Icons.check_circle_outline;
    } else if (status == 'warning') {
      themeColor = Colors.orange;
      title = "Warning Case";
      message = "Patient needs attention and follow-up.";
      icon = Icons.warning_amber_rounded;
    } else {
      themeColor = Colors.red;
      title = "Critical Case";
      message = "Urgent medical intervention required!";
      icon = Icons.error_outline;
    }

    return Scaffold(
      backgroundColor: const Color(0xffE9EEF6),
      appBar: AppBar(
        backgroundColor: themeColor,
        title: Text(title),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 120, color: themeColor),
              const SizedBox(height: 20),
              Text(
                title,
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: themeColor),
              ),
              const SizedBox(height: 10),
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 18, color: Colors.black54),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: themeColor,
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text("Back to Home", style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}