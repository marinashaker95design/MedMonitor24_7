class UserModel {
  final String? id;
  final String? email;
  final String? phoneNumber;
  final String? userName;
  final String? token;
  final String? tockenAgora; // مكتوبة كدة في الباك عندك بحرف c زيادة
  final String? tockenUserAgoraChat;
  final int? role; // 1: SuperAdmin, 2: Doctor, 3: Nurse, 4: Patient
  final String? imageUrl;
  final String? specialization;

  UserModel({
    this.id,
    this.email,
    this.phoneNumber,
    this.userName,
    this.token,
    this.tockenAgora,
    this.tockenUserAgoraChat,
    this.role,
    this.imageUrl,
    this.specialization,
  });

  // دالة تحويل الـ JSON اللي جاي من الـ API لكائن (Object) في دارت
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id']?.toString(),
      email: json['email'],
      phoneNumber: json['phoneNumber'],
      userName: json['userName'],
      token: json['token'],
      tockenAgora: json['tockenAgora'], // الباك إيند كاتبها كدة بالظبط في الـ DTO
      tockenUserAgoraChat: json['tockenUserAgoraChat'],
      role: json['role'] is int ? json['role'] : int.tryParse(json['role']?.toString() ?? ''),
      imageUrl: json['imageUrl'],
      specialization: json['specialization'],
    );
  }

  // دالة تحويل الكائن لـ JSON لو حابة تبعتي بيانات للباك
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'phoneNumber': phoneNumber,
      'userName': userName,
      'token': token,
      'tockenAgora': tockenAgora,
      'tockenUserAgoraChat': tockenUserAgoraChat,
      'role': role,
      'imageUrl': imageUrl,
      'specialization': specialization,
    };
  }
}