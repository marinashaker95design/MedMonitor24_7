import 'package:flutter/material.dart';

class DoctorProfileScreen extends StatelessWidget {
  const DoctorProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF7CA1FF),
      extendBody: true,
      body: Column(
        children: [
          const SizedBox(height: 50),
          const Text(
            "Profile",
            style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          const Text(
            "Dr . Magdy Osama",
            style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 20),
          Center(
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(color: Colors.white38, shape: BoxShape.circle),
              child: const CircleAvatar(
                radius: 75,
                backgroundColor: Colors.white,
                backgroundImage: AssetImage("assets/images/doctor2.jpg"),
              ),
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            "Cardiologist",
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
          const SizedBox(height: 25),
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(25, 40, 25, 100),
              decoration: const BoxDecoration(
                color: Color(0xFFE9EEF6),
                borderRadius: BorderRadius.vertical(top: Radius.circular(50)),
              ),
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    _buildProfileInfoItem("Email", "magdy****gmail.com"),
                    const SizedBox(height: 15),
                    _buildProfileInfoItem("Password", "**************"),
                    const SizedBox(height: 15),
                    _buildProfileInfoItem("Date of birth", "11/9/2000"),
                    const SizedBox(height: 15),
                    _buildProfileInfoItem("Specialist", "radiologist"),
                    const SizedBox(height: 15),
                    _buildProfileInfoItem("Gender", "Male"),
                    const SizedBox(height: 15),
                    _buildProfileInfoItem("Phone", "01256789102"),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildCurvedBottomNav(context),
    );
  }

  Widget _buildProfileInfoItem(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Color(0xFF3B5BB5), fontWeight: FontWeight.bold, fontSize: 16)),
          Text(value, style: const TextStyle(color: Colors.grey, fontSize: 16)),
        ],
      ),
    );
  }

  Widget _buildCurvedBottomNav(BuildContext context) {
    double deviceWidth = MediaQuery.of(context).size.width;
    return Container(
      height: 80,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          CustomPaint(
            size: Size(deviceWidth, 80),
            painter: _StaticCirclePainter(xOffsetPercent: 0.833),
          ),
          Positioned(
            left: (deviceWidth * 0.833) - 30,
            top: -10,
            child: Container(
              width: 60,
              height: 60,
              decoration: const BoxDecoration(color: Color(0xFF7CA1FF), shape: BoxShape.circle),
              child: const Icon(Icons.person, color: Colors.white, size: 30),
            ),
          ),
          SizedBox(
            height: 80,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  icon: const Icon(Icons.home_outlined, color: Colors.white, size: 30),
                  onPressed: () => Navigator.pushNamed(context, '/doctor'),
                ),
                IconButton(
                  icon: const Icon(Icons.assignment_turned_in_outlined, color: Colors.white, size: 30),
                  onPressed: () => Navigator.pushNamed(context, '/tasks'),
                ),
                const SizedBox(width: 60), // مكان الـ Profile
              ],
            ),
          ),
        ],
      ),
    );
  }
} // نهاية كلاس DoctorProfileScreen

// الكلاسات دي لازم تكون بره الكلاس الأساسي
class _StaticCirclePainter extends CustomPainter {
  final double xOffsetPercent;
  _StaticCirclePainter({required this.xOffsetPercent});

  @override
  void paint(Canvas canvas, Size size) {
    // استخدمت اللون 0xFF3B5998 ليتماشى مع لون الـ Nav Bar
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