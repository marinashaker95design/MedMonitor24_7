import 'package:flutter/material.dart';

class DoctorHomeScreen extends StatelessWidget {
  const DoctorHomeScreen({Key? key}) : super(key: key);

  // ميثود لإظهار رسالة تسجيل الخروج (وضعت هنا داخل الكلاس)
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 20),
              const Text(
                "Are you sure to log out ?",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF4A4A4A),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // زر تسجيل الخروج الأزرق
                  SizedBox(
                    width: 120,
                    height: 45,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF7CA1FF),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () {
                        // الانتقال لصفحة الـ login ومسح كل ما قبلها في الـ Stack
                        Navigator.pushNamedAndRemoveUntil(
                          context,
                          '/login',
                              (route) => false,
                        );
                      },
                      child: const Text("log out", style: TextStyle(color: Colors.white, fontSize: 16)),
                    ),
                  ),
                  // زر الإلغاء الرمادي
                  SizedBox(
                    width: 120,
                    height: 45,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFA5A5A5),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () => Navigator.pop(context),
                      child: const Text("Cancel", style: TextStyle(color: Colors.white, fontSize: 16)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    List<String> units = ["A", "B", "C", "D", "E", "F", "G"];

    return Scaffold(
      backgroundColor: const Color(0xFFE9EEF6),
      extendBody: true,
      drawer: _buildDrawer(context),
      body: Column(
        children: [
          /// --- AppBar Custom ---
          Container(
            height: 120,
            padding: const EdgeInsets.only(top: 40, left: 10, right: 10),
            decoration: const BoxDecoration(
              color: Color(0xFF7CA1FF),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
            ),
            child: Stack(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Builder(
                    builder: (context) => IconButton(
                      icon: const Icon(Icons.menu, color: Colors.white, size: 30),
                      onPressed: () => Scaffold.of(context).openDrawer(),
                    ),
                  ),
                ),
                const Align(
                  alignment: Alignment.center,
                  child: Text(
                    "Units",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 15),
          /// --- Doctor Info ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 35,
                  backgroundColor: Colors.white,
                  backgroundImage: AssetImage("assets/images/Doctor2.jpg"),
                ),
                const SizedBox(width: 15),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Dr . Magdy Osama",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF3B5BB5),
                      ),
                    ),
                    Text(
                      "Cardiologist",
                      style: TextStyle(fontSize: 16, color: Color(0xFF7CA1FF)),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          /// --- GridView ---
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
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () => Navigator.pushNamed(context, '/beds'),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            top: 10,
                            left: 12,
                            child: Text(
                              units[index],
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF3B5BB5),
                              ),
                            ),
                          ),
                          Center(
                            child: Padding(
                              padding: const EdgeInsets.all(15.0),
                              child: Image.asset(
                                "assets/images/unit.png",
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          /// --- Add Patient Button ---
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 110),
            child: SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF7CA1FF),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                onPressed: () => Navigator.pushNamed(context, '/addPatient'),
                child: const Text(
                  "add patient",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    double deviceWidth = MediaQuery.of(context).size.width;
    return Container(
      height: 80,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          CustomPaint(
            size: Size(deviceWidth, 80),
            painter: _StaticCirclePainter(xOffsetPercent: 0.166),
          ),
          Positioned(
            left: (deviceWidth * 0.166) - 30,
            top: -10,
            child: Container(
              width: 60,
              height: 60,
              decoration: const BoxDecoration(color: Color(0xFF7CA1FF), shape: BoxShape.circle),
              child: const Icon(Icons.home, color: Colors.white, size: 30),
            ),
          ),
          SizedBox(
            height: 80,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                const SizedBox(width: 60),
                IconButton(
                  icon: const Icon(Icons.assignment_turned_in_outlined, color: Colors.white, size: 30),
                  onPressed: () => Navigator.pushNamed(context, '/tasks'),
                ),
                IconButton(
                  icon: const Icon(Icons.person_outline, color: Colors.white, size: 30),
                  onPressed: () => Navigator.pushNamed(context, '/doctorProfile'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(top: 50, bottom: 20),
            decoration: const BoxDecoration(
              color: Color(0xff6D8FEF),
              borderRadius: BorderRadius.only(bottomRight: Radius.circular(60)),
            ),
            child: Column(
              children: const [
                CircleAvatar(
                  radius: 40,
                  backgroundImage: AssetImage("assets/images/Doctor2.jpg"),
                ),
                SizedBox(height: 10),
                Text("Dr . Magdy Osama", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                Text("Cardiologist", style: TextStyle(fontSize: 16, color: Colors.white70)),
              ],
            ),
          ),
          const SizedBox(height: 20),
          _drawerItem(Icons.person, "Profile", () => Navigator.pushNamed(context, '/updateDoctorProfile')),
          _drawerItem(Icons.settings, "Settings", () => Navigator.pushNamed(context, '/settings')),
          _drawerItem(Icons.help_outline, "Help", () => Navigator.pushNamed(context, '/help')),
          // استدعاء الـ Dialog مع غلق الـ Drawer أولًا ليكون المشهد أنظف
          _drawerItem(Icons.logout, "Log out", () {
            Navigator.pop(context); // غلق الـ Drawer
            _showLogoutDialog(context); // فتح رسالة التأكيد
          }),
        ],
      ),
    );
  }

  Widget _drawerItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}

class _StaticCirclePainter extends CustomPainter {
  final double xOffsetPercent;
  _StaticCirclePainter({required this.xOffsetPercent});

  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()..color = const Color(0xFF719EFF)..style = PaintingStyle.fill;
    double r = 35;
    double x = size.width * xOffsetPercent;

    Path path = Path()
      ..moveTo(0, 20)
      ..lineTo(x - r, 20)
      ..arcToPoint(Offset(x + r, 20), radius: Radius.circular(r), clockwise: false)
      ..lineTo(size.width, 20)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawShadow(path, Colors.black, 5, true);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}