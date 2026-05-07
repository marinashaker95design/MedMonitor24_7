class UserProfile {
  final String name;
  final String email;
  final String phone;
  final String dob;
  final String gender;
  final String password;       // ✅ لازم السطر ده يكون موجود
  final String? specialization; // ✅ والسطر ده بتاع التخصص
  final String? imageUrl; // 👈 ضيفي السطر ده هنا

  UserProfile({
    required this.name,
    required this.email,
    required this.phone,
    required this.dob,
    required this.gender,
    required this.password,     // ✅ لازم يكون مطلوب هنا
    this.specialization,
    this.imageUrl, // 👈 وضيفيه هنا كمان في الـ Constructor
  });
}
