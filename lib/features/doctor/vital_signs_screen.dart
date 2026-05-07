import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
// تأكدي من صحة هذه المسارات بناءً على هيكلة مشروعك
import '../../models/vital_sign_model.dart';
import '../../providers/vital_sign_provider.dart';

class DayItem {
  final int day;
  final String weekday;
  final String month;
  const DayItem({required this.day, required this.weekday, required this.month});
}

class VitalCell {
  final String time;
  final dynamic value;
  const VitalCell({required this.time, required this.value});
}

class VitalRowData {
  final String label;
  final List<VitalCell> cells;
  const VitalRowData({required this.label, required this.cells});
}

class VitalSignsScreen extends StatefulWidget {
  const VitalSignsScreen({super.key});

  @override
  State<VitalSignsScreen> createState() => _VitalSignsScreenState();
}

class _VitalSignsScreenState extends State<VitalSignsScreen> {
  int _selectedDay = DateTime.now().day;
  static const Color _primaryThemeBlue = Color(0xFF719EFF);
  static const Color _accentDarkBlue = Color(0xFF2E55A7);
  static const Color _bgColor = Color(0xFFEDF3FF);

  @override
  void initState() {
    super.initState();
    // جلب البيانات عند فتح الشاشة
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // بنستلم الـ Patient ID اللي مبعوت من الشاشة اللي قبلها
      final String patientId = ModalRoute.of(context)!.settings.arguments as String;
      Provider.of<VitalSignProvider>(context, listen: false).fetchPatientSigns(patientId);
    });
  }

  // دالة لتحويل البيانات الخام من الـ API لصفوف (Rows) قابلة للعرض في الـ UI بتاعك
  List<VitalRowData> _processData(List<VitalSignModel> allSigns) {
    // فلترة البيانات لليوم المختار فقط
    final dailyData = allSigns.where((s) => s.recordedAt.day == _selectedDay).toList();

    return [
      VitalRowData(
        label: 'Heart',
        cells: dailyData.map((s) => VitalCell(
            time: DateFormat('h a').format(s.recordedAt),
            value: s.heartRate
        )).toList(),
      ),
      VitalRowData(
        label: 'Temp',
        cells: dailyData.map((s) => VitalCell(
            time: DateFormat('h a').format(s.recordedAt),
            value: s.temperature
        )).toList(),
      ),
      VitalRowData(
        label: 'Pressure',
        cells: dailyData.map((s) => VitalCell(
            time: DateFormat('h a').format(s.recordedAt),
            value: s.bloodPressure
        )).toList(),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<VitalSignProvider>(context);
    final rows = _processData(provider.allSigns);

    return Scaffold(
      backgroundColor: _bgColor,
      body: Column(
        children: [
          _buildHeader(context),
          const SizedBox(height: 8),
          _buildWeekStrip(),
          const SizedBox(height: 8),
          Expanded(
            child: provider.isLoading
                ? const Center(child: CircularProgressIndicator(color: _primaryThemeBlue))
                : rows.every((r) => r.cells.isEmpty)
                ? const Center(child: Text("No vital signs recorded for this day"))
                : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: rows.length,
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _buildVitalRow(rows[index]),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 22, bottom: 12),
      decoration: const BoxDecoration(
          color: _primaryThemeBlue,
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(15),
              bottomRight: Radius.circular(15)
          )
      ),
      child: SafeArea(
        child: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white, size: 22),
              onPressed: () => Navigator.pop(context),
            ),
            const Expanded(
              child: Text(
                'Vital sign',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(width: 48), // لموازنة زر الرجوع
          ],
        ),
      ),
    );
  }

  Widget _buildWeekStrip() {
    final now = DateTime.now();
    final daysInMonth = DateUtils.getDaysInMonth(now.year, now.month);
    final monthName = DateFormat('MMM').format(now);
    final days = List.generate(daysInMonth, (index) {
      final date = DateTime(now.year, now.month, index + 1);
      return DayItem(
        day: date.day,
        weekday: DateFormat('EEE').format(date).toUpperCase(),
        month: monthName,
      );
    });

    return SizedBox(
      height: 85,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: days.length,
        itemBuilder: (context, index) {
          final d = days[index];
          final isSelected = d.day == _selectedDay;
          return GestureDetector(
            onTap: () => setState(() => _selectedDay = d.day),
            child: Container(
              width: 50,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                color: isSelected ? _accentDarkBlue : Colors.transparent,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(d.month, style: TextStyle(fontSize: 10, color: isSelected ? Colors.white : Colors.black87)),
                  Text('${d.day}', style: TextStyle(fontSize: 16, color: isSelected ? Colors.white : Colors.black87, fontWeight: FontWeight.bold)),
                  Text(d.weekday, style: TextStyle(fontSize: 10, color: isSelected ? Colors.white : Colors.black87)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildVitalRow(VitalRowData row) {
    return Row(
      children: [
        Container(
          width: 70,
          height: 85,
          decoration: BoxDecoration(color: _accentDarkBlue, borderRadius: BorderRadius.circular(12)),
          alignment: Alignment.center,
          child: Text(
            row.label,
            style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: SizedBox(
            height: 85,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: row.cells.length,
              separatorBuilder: (_, __) => const SizedBox(width: 6),
              itemBuilder: (context, index) => _buildCell(row.cells[index]),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCell(VitalCell cell) {
    return Container(
      width: 52,
      decoration: BoxDecoration(color: _primaryThemeBlue, borderRadius: BorderRadius.circular(10)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text(cell.time, style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold)),
          Container(height: 1.5, width: 30, color: Colors.white),
          Text(
            '${cell.value}',
            style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}