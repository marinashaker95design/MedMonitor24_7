class VitalSignModel {
  final int id;
  final String patientId;
  final double temperature;
  final int heartRate;
  final int bloodPressure;
  final DateTime recordedAt;

  VitalSignModel({
    required this.id,
    required this.patientId,
    required this.temperature,
    required this.heartRate,
    required this.bloodPressure,
    required this.recordedAt,
  });

  factory VitalSignModel.fromJson(Map<String, dynamic> json) {
    return VitalSignModel(
      id: json['id'] ?? 0,
      patientId: json['patientId'] ?? '',
      // الباك إيند بيبعت float، فلاتر بيحتاج يحولها لـ double بأمان
      temperature: (json['temperature'] as num).toDouble(),
      heartRate: json['heartRate'] ?? 0,
      bloodPressure: json['bloodPressure'] ?? 0,
      recordedAt: DateTime.parse(json['recordedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'patientId': patientId,
      'temperature': temperature,
      'heartRate': heartRate,
      'bloodPressure': bloodPressure,
      'recordedAt': recordedAt.toIso8601String(),
    };
  }
}