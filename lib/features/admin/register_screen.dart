import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:med_monitor/providers/auth_provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController(); // 🔹 وحدة تحكم لرقم الهاتف
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  String selectedRole = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffE9EEF6),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 50),
        child: Column(
          children: [
            const Text(
              "Create Account",
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Color(0xff2F4F9F),
              ),
            ),
            const SizedBox(height: 30),

            buildTextField("Full Name", nameController, false),
            buildTextField("Email", emailController, false),
            // 🔹 إضافة حقل رقم الهاتف هنا
            buildTextField("Phone Number", phoneController, false, isPhone: true),
            buildTextField("Password", passwordController, true),
            buildTextField("Confirm Password", confirmPasswordController, true),

            const SizedBox(height: 30),

            const Text(
              "CHOOSE YOUR ROLE",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xff2F4F9F),
              ),
            ),
            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(child: buildRoleItem("Doctor", "assets/images/Doctor2.jpg")),
                const SizedBox(width: 20),
                Expanded(child: buildRoleItem("Nurse", "assets/images/nurse.jpg")),
              ],
            ),

            const SizedBox(height: 40),

            // زرار الـ Sign up
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff6D8FEF),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                onPressed: () async {
                  // 🔹 التحقق من أن جميع الحقول ممتلئة بما فيها الهاتف
                  if (nameController.text.isEmpty ||
                      emailController.text.isEmpty ||
                      phoneController.text.isEmpty ||
                      passwordController.text.isEmpty ||
                      selectedRole == "") {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Please fill all fields and select a role")),
                    );
                    return;
                  }

                  final authProvider = Provider.of<AuthProvider>(context, listen: false);

                  // نداء دالة الـ Register مع تمرير رقم الهاتف
                  bool success = await authProvider.register(
                    username: nameController.text, // الـ API بيسميه userName
                    email: emailController.text,
                    phone: phoneController.text, // 🔹 إرسال رقم الهاتف للـ Provider
                    password: passwordController.text,
                    role: selectedRole,
                  );

                  if (success) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Account Created Successfully!")),
                    );
                    Navigator.pop(context);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Registration Failed! Please try again.")),
                    );
                  }
                },
                child: const Text("Sign up", style: TextStyle(color: Colors.white, fontSize: 20)),
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFF719EFF), width: 2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                onPressed: () => Navigator.pushNamed(context, '/login'),
                child: const Text(
                  "Already have an account",
                  style: TextStyle(color: Color(0xff6D8FEF), fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 تعديل الـ Widget لاستقبال نوع الكيبورد الخاص بالهاتف
  Widget buildTextField(String hint, TextEditingController controller, bool isPass, {bool isPhone = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        obscureText: isPass,
        // إذا كان هاتف يظهر كيبورد الأرقام، إذا كان إيميل يظهر كيبورد الإيميل
        keyboardType: isPhone
            ? TextInputType.phone
            : (hint == "Email" ? TextInputType.emailAddress : TextInputType.text),
        decoration: InputDecoration(
          hintText: hint,
          filled: true,
          fillColor: Colors.white,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xff6D8FEF)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xff2F4F9F), width: 2),
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }

  Widget buildRoleItem(String roleName, String imagePath) {
    bool isSelected = selectedRole == roleName;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedRole = roleName;
        });
      },
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                color: isSelected ? const Color(0xff2F4F9F) : Colors.transparent,
                width: 3,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                )
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(imagePath, width: 100, height: 100, fit: BoxFit.contain),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            roleName,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: isSelected ? const Color(0xff2F4F9F) : const Color(0xff2F4F9F).withOpacity(0.6),
            ),
          ),
        ],
      ),
    );
  }
}