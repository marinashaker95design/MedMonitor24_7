import 'package:flutter/material.dart';

class UpdateDoctorProfileScreen extends StatefulWidget {
  const UpdateDoctorProfileScreen({Key? key}) : super(key: key);

  @override
  State<UpdateDoctorProfileScreen> createState() => _UpdateDoctorProfileScreenState();
}

class _UpdateDoctorProfileScreenState extends State<UpdateDoctorProfileScreen> {
  // الكنترولرز للبيانات
  final TextEditingController _nameController = TextEditingController(text: "Dr. Ahmed Ali");
  final TextEditingController _roleController = TextEditingController(text: "Consultant");
  final TextEditingController _phoneController = TextEditingController(text: "01012345678");
  final TextEditingController _emailController = TextEditingController(text: "doctor@example.com");
  final TextEditingController _dobController = TextEditingController(text: "1985-05-20");
  final TextEditingController _specController = TextEditingController(text: "Cardiology");

  String? _selectedGender = 'Male';
  bool _isLoading = false;

  // دالة لاختيار التاريخ من البوكس (Date Picker)
  // دالة لاختيار التاريخ مع تعديل الألوان
  Future<void> _selectDate(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(1990),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      // 🔥 هنا نقوم بتغيير الألوان
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF7CA1FF), // لون الدائرة المختارة والشريط العلوي
              onPrimary: Colors.white,    // لون النص فوق اللون الأساسي
              onSurface: Color(0xFF3B5BB5), // لون أرقام الأيام والنصوص
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: const Color(0xFF3B5BB5), // لون أزرار OK و Cancel
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _dobController.text = "${picked.year}-${picked.month}-${picked.day}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE9EEF6),
      appBar: AppBar(
        backgroundColor: const Color(0xFF7CA1FF),
        elevation: 0,
        centerTitle: true,
        title: const Text("Profile", style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(bottom: Radius.circular(20))),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: Column(
          children: [
            const SizedBox(height: 30),

            Center(
              child: CircleAvatar(
                radius: 65,
                backgroundColor: Colors.white,
                child: CircleAvatar(
                  radius: 60,
                  backgroundImage: AssetImage("assets/images/doctor2.jpg"),
                ),
              ),
            ),

            const SizedBox(height: 30),

            _buildTextField("Name", _nameController),
            const SizedBox(height: 15),
            _buildTextField("Role", _roleController),
            const SizedBox(height: 15),
            _buildTextField("Phone", _phoneController),
            const SizedBox(height: 15),
            _buildTextField("Email", _emailController),
            const SizedBox(height: 15),

            // حقل التاريخ مع خاصية الضغط لفتح البوكس
            _buildTextField(
                "Date of birth",
                _dobController,
                isDate: true,
                onTap: () => _selectDate(context)
            ),

            const SizedBox(height: 15),
            _buildTextField("Specialization", _specController),

            const SizedBox(height: 20),
            _buildGenderSelection(),
            const SizedBox(height: 30),
            _buildUpdateButton(),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, {bool isDate = false, VoidCallback? onTap}) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xffFFFFFF),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFF719EFF).withOpacity(0.5)),
      ),
      child: TextFormField(
        controller: controller,
        readOnly: isDate, // نجعله للقراءة فقط إذا كان تاريخ ليجبر المستخدم على الضغط على الأيقونة
        onTap: onTap,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.grey),
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          border: InputBorder.none,
          suffixIcon: isDate
              ? IconButton(icon: const Icon(Icons.calendar_month_outlined, color: Color(0xFF7CA1FF)), onPressed: onTap)
              : null,
        ),
      ),
    );
  }

  // ... (بقية الميثودز للـ Gender و الزر كما هي في الكود السابق)
  Widget _buildGenderSelection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Radio<String>(value: 'Male', groupValue: _selectedGender, activeColor: const Color(0xFF7CA1FF), onChanged: (v) => setState(() => _selectedGender = v)),
        const Text("Male", style: TextStyle(color: Color(0xFF3B5BB5), fontSize: 18, fontWeight: FontWeight.w600)),
        const SizedBox(width: 40),
        Radio<String>(value: 'Female', groupValue: _selectedGender, activeColor: const Color(0xFF7CA1FF), onChanged: (v) => setState(() => _selectedGender = v)),
        const Text("Female", style: TextStyle(color: Color(0xFF3B5BB5), fontSize: 18, fontWeight: FontWeight.w600)),
      ],
    );
  }

  Widget _buildUpdateButton() {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF7CA1FF), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
        onPressed: _isLoading ? null : () {
          setState(() => _isLoading = true);
          Future.delayed(const Duration(seconds: 2), () {
            if (mounted) {
              setState(() => _isLoading = false);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Profile Updated Successfully!")));
            }
          });
        },
        child: _isLoading ? const CircularProgressIndicator(color: Colors.white) : const Text("Update Profile", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
      ),
    );
  }
}