import 'package:flutter/material.dart';
import 'dart:math';
import '../../models/user_model.dart';

class MonitorScreen extends StatefulWidget {
  final UserModel patient; // نستخدم الموديل الموحد للمشروع

  const MonitorScreen({
    super.key,
    required this.patient,
  });

  @override
  State<MonitorScreen> createState() => _MonitorScreenState();
}

class _MonitorScreenState extends State<MonitorScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // استخراج القيم من اليوزر موديل أو وضع قيم افتراضية لو كانت null
    final int bpm = 75; // ممكن مستقبلاً تربطيها بـ widget.patient.currentBpm
    final int brain = 65;
    final int resp = 20;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF020E1A), Color(0xFF041830)],
            ),
          ),
          child: Row(
            children: [
              // القسم الأيسر: الأرقام الأساسية
              SizedBox(
                width: 55,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _vitalLabel('$bpm', 'BPM', const Color(0xFF00FF88)),
                    _vitalLabel('$brain', '%', const Color(0xFF719EFF)),
                    _vitalLabel('$resp', 'RPM', const Color(0xFFFFD700)),
                  ],
                ),
              ),
              // المنتصف: الموجات المتحركة
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _waveRow(WaveType.ecg, const Color(0xFF00FF88), _controller.value),
                    _waveRow(WaveType.brain, const Color(0xFF719EFF), _controller.value),
                    _waveRow(WaveType.resp, const Color(0xFFFFD700), _controller.value),
                  ],
                ),
              ),
              // القسم الأيمن: إحصائيات إضافية
              Container(
                width: 70,
                margin: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _statBox('EtO2', '98', 'mOs', const Color(0xFF00FF88)),
                    _statBox('NIBP', '120/80', '(93)', const Color(0xFFFF4444)),
                    _statBox('TEMP', '36.6', '°C', const Color(0xFF719EFF)),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _vitalLabel(String value, String unit, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(unit, style: TextStyle(color: color.withOpacity(0.8), fontSize: 8, fontWeight: FontWeight.bold)),
        Text(value, style: TextStyle(color: color, fontSize: 18, fontWeight: FontWeight.w900, height: 1.1)),
      ],
    );
  }

  Widget _waveRow(WaveType type, Color color, double phase) {
    return SizedBox(
      height: 30,
      child: CustomPaint(
        painter: MonitorPainter(type: type, color: color, phase: phase),
        child: Container(),
      ),
    );
  }

  Widget _statBox(String label, String val1, String val2, Color color) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: Colors.white38, fontSize: 7)),
        Text(val1, style: TextStyle(color: color, fontSize: 9, fontWeight: FontWeight.bold)),
        Text(val2, style: TextStyle(color: color.withOpacity(0.6), fontSize: 7)),
      ],
    );
  }
}

enum WaveType { ecg, brain, resp }

class MonitorPainter extends CustomPainter {
  final WaveType type;
  final Color color;
  final double phase;

  MonitorPainter({required this.type, required this.color, required this.phase});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    final path = Path();
    final double mid = size.height / 2;
    final double width = size.width;

    if (type == WaveType.ecg) {
      for (double i = 0; i < width; i++) {
        double x = i;
        double relativeX = (i / width + phase) % 1.0;
        double y = mid;

        if (relativeX > 0.1 && relativeX < 0.15) y -= 15;
        else if (relativeX >= 0.15 && relativeX < 0.2) y += 15;

        if (i == 0) path.moveTo(x, y);
        else path.lineTo(x, y);
      }
    } else {
      for (double i = 0; i < width; i++) {
        double freq = (type == WaveType.brain) ? 0.15 : 0.08;
        double amp = (type == WaveType.brain) ? 8 : 5;
        double y = mid + sin((i * freq) + (phase * 2 * pi)) * amp;
        if (i == 0) path.moveTo(i, y);
        else path.lineTo(i, y);
      }
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}