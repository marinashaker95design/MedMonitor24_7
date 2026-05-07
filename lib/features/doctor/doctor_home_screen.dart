import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../providers/doctor_provider.dart';
import 'user_profile.dart'; // تأكدي أن هذا الموديل متوافق أو استبدليه بـ UserModel
import 'doctor_custom_drawer.dart';
import '../../core/nav_painter.dart';
import '../../features/doctor/doctor_profile_screen.dart';

class DoctorHomeScreen extends StatefulWidget {
  final UserProfile user;
  final Function(UserProfile) onUpdate;

  const DoctorHomeScreen({
    Key? key,
    required this.user,
    required this.onUpdate,
  }) : super(key: key);

  @override
  State<DoctorHomeScreen> createState() => _DoctorHomeScreenState();
}

class _DoctorHomeScreenState extends State<DoctorHomeScreen> {
  late UserProfile currentUser;
  int _selectedIndex = 0;
  DateTime selectedDate = DateTime.now();
  List<DateTime> days = List.generate(14, (index) => DateTime.now().add(Duration(days: index)));

  @override
  void initState() {
    super.initState();
    currentUser = widget.user;

    // جلب البيانات الأولية عند فتح الشاشة
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final doctorProvider = Provider.of<DoctorProvider>(context, listen: false);
      // بننادي على الوحدة الأولى كافتراضية عند التحميل
      doctorProvider.fetchBedsByUnit("1");
    });
  }

  void _updateUser(UserProfile newUser) {
    setState(() => currentUser = newUser);
    widget.onUpdate(newUser);
  }

  @override
  Widget build(BuildContext context) {
    final doctorProvider = Provider.of<DoctorProvider>(context);

    return Scaffold(
      extendBody: true,
      backgroundColor: const Color(0xFFE9EEF6),
      drawer: _selectedIndex == 0
          ? CustomSideDrawer(
        user: currentUser,
        onUpdate: _updateUser,
        onProfileBack: () => setState(() {}),
      )
          : null,
      bottomNavigationBar: _buildCurvedBottomNav(context),
      body: doctorProvider.isLoading
          ? const Center(child: CircularProgressIndicator(color: Color(0xFF7CA1FF)))
          : _buildBodyContent(doctorProvider),
    );
  }

  Widget _buildBodyContent(DoctorProvider provider) {
    switch (_selectedIndex) {
      case 0: return _buildUnitsView(provider);
      case 1: return _buildTasksView(provider);
      case 2:
        return DoctorProfileScreen(
          user: currentUser,
          onUpdate: _updateUser,
        );
      default: return _buildUnitsView(provider);
    }
  }

  // --- عرض الوحدات (Units) ---
  Widget _buildUnitsView(DoctorProvider provider) {
    // قائمة الوحدات المتاحة في المستشفى
    List<String> units = ["1", "2", "3", "4"];

    return Column(
      children: [
        _buildHeader("Hospital Units"),
        const SizedBox(height: 15),
        _buildDoctorInfo(),
        const SizedBox(height: 10),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: GridView.builder(
              itemCount: units.length,
              physics: const BouncingScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 15,
                crossAxisSpacing: 15,
                childAspectRatio: 0.85,
              ),
              itemBuilder: (context, index) => _buildUnitCard(context, units[index]),
            ),
          ),
        ),
        _buildAddPatientButton(context),
        const SizedBox(height: 100),
      ],
    );
  }

  // --- باقي الـ Widgets (تم إصلاح المسميات لتتوافق مع الـ Provider) ---

  Widget _buildUnitCard(BuildContext context, String unitName) {
    return InkWell(
      onTap: () {
        // الانتقال لشاشة السراير مع تمرير اسم الوحدة المختارة
        Navigator.pushNamed(context, '/beds', arguments: unitName);
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
          border: Border.all(color: const Color(0xFF7CA1FF).withOpacity(0.2)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.door_sliding_outlined, size: 40, color: Color(0xFF7CA1FF)),
            const SizedBox(height: 10),
            Text("Unit $unitName",
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF3B5BB5))),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(String title) {
    return Container(
      height: 120,
      padding: const EdgeInsets.only(top: 40, left: 10, right: 10),
      decoration: const BoxDecoration(
        color: Color(0xFF7CA1FF),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
      ),
      child: Stack(
        children: [
          if (_selectedIndex == 0)
            Align(
              alignment: Alignment.centerLeft,
              child: Builder(
                builder: (context) => IconButton(
                  icon: const Icon(Icons.menu, color: Colors.white, size: 30),
                  onPressed: () => Scaffold.of(context).openDrawer(),
                ),
              ),
            ),
          Align(
            alignment: Alignment.center,
            child: Text(title, style: const TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildDoctorInfo() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          CircleAvatar(
            radius: 35,
            backgroundColor: Colors.white,
            backgroundImage: currentUser.imageUrl != null
                ? NetworkImage(currentUser.imageUrl!)
                : const AssetImage("assets/doctor (1).png") as ImageProvider,
          ),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Dr. ${currentUser.name}",
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF3B5BB5))),
              Text(currentUser.specialization ?? "Medical Specialist",
                  style: const TextStyle(fontSize: 15, color: Color(0xFF7CA1FF))),
            ],
          ),
        ],
      ),
    );
  }

  // --- شاشة المهام (Tasks) ---
  Widget _buildTasksView(DoctorProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeader("Schedule"),
        const SizedBox(height: 20),
        _buildTaskDateHeader(),
        const SizedBox(height: 20),
        _buildCalendarStrip(),
        const SizedBox(height: 20),
        Expanded(
          child: _buildEmptyState(), // حالياً نعرض حالة فارغة لحين ربط الـ Tasks بالـ API
        ),
        const SizedBox(height: 100),
      ],
    );
  }

  // ... (باقي الـ UI الخاص بالكاليندر والـ BottomNav يظل كما هو لعدم وجود أخطاء منطقية فيه)

  Widget _buildCalendarStrip() {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: days.length,
        itemBuilder: (context, index) {
          DateTime dayDate = days[index];
          bool isSelected = dayDate.day == selectedDate.day && dayDate.month == selectedDate.month;
          return GestureDetector(
            onTap: () => setState(() => selectedDate = dayDate),
            child: _buildCalendarDay(
              DateFormat('MMM').format(dayDate),
              dayDate.day.toString(),
              DateFormat('E').format(dayDate).toUpperCase(),
              isSelected: isSelected,
            ),
          );
        },
      ),
    );
  }

  Widget _buildCalendarDay(String month, String day, String weekday, {bool isSelected = false}) {
    return Container(
      width: 65,
      margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF3B5BB5) : Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: isSelected ? null : Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(month, style: TextStyle(color: isSelected ? Colors.white70 : Colors.grey, fontSize: 10)),
          Text(day, style: TextStyle(color: isSelected ? Colors.white : Colors.black, fontSize: 18, fontWeight: FontWeight.bold)),
          Text(weekday, style: TextStyle(color: isSelected ? Colors.white70 : Colors.grey, fontSize: 10)),
        ],
      ),
    );
  }

  Widget _buildTaskDateHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(DateFormat('MMMM d, yyyy').format(selectedDate), style: const TextStyle(fontSize: 14, color: Colors.grey)),
              const Text("Daily Tasks", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF3B5BB5))),
            ],
          ),
          IconButton(
            onPressed: () => Navigator.pushNamed(context, '/add_task'),
            icon: const Icon(Icons.add_circle, color: Color(0xFF7CA1FF), size: 35),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.event_available, size: 60, color: Colors.grey.withOpacity(0.3)),
          const SizedBox(height: 10),
          const Text("No tasks for today", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildAddPatientButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: SizedBox(
        width: double.infinity,
        height: 55,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF7CA1FF),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))
          ),
          onPressed: () => Navigator.pushNamed(context, '/add_patient', arguments: {'user': currentUser, 'onUpdate': _updateUser}),
          child: const Text("Add New Patient", style: TextStyle(fontSize: 18, color: Colors.white)),
        ),
      ),
    );
  }

  Widget _buildCurvedBottomNav(BuildContext context) {
    double deviceWidth = MediaQuery.of(context).size.width;
    double unitWidth = deviceWidth / 3;
    return Container(
      height: 85,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          CustomPaint(
            size: Size(deviceWidth, 85),
            painter: DynamicCirclePainter(xOffsetPercent: (_selectedIndex * unitWidth + unitWidth / 2) / deviceWidth),
          ),
          AnimatedPositioned(
            duration: const Duration(milliseconds: 400),
            left: (_selectedIndex * unitWidth) + (unitWidth / 2) - 28,
            top: 0,
            child: Container(
              decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFF719EFF)),
              padding: const EdgeInsets.all(10),
              child: Icon(_getIconForIndex(_selectedIndex), color: Colors.white, size: 28),
            ),
          ),
          Positioned(
            bottom: 15, width: deviceWidth,
            child: Row(
              children: [
                _buildNavItem(0, Icons.home_outlined),
                _buildNavItem(1, Icons.assignment_turned_in_outlined),
                _buildNavItem(2, Icons.person_outline),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon) {
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedIndex = index),
        child: Opacity(opacity: _selectedIndex == index ? 0 : 1, child: Icon(icon, color: Colors.white, size: 28)),
      ),
    );
  }

  IconData _getIconForIndex(int index) {
    if (index == 0) return Icons.home;
    if (index == 1) return Icons.assignment_turned_in;
    return Icons.person;
  }
}