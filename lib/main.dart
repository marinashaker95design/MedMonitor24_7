import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

// --- Providers ---
import 'providers/auth_provider.dart';
import 'providers/doctor_provider.dart';
import 'providers/notification_provider.dart';

// --- Models ---
import 'models/user_model.dart';
import 'features/doctor/user_profile.dart';

// --- Screens: Splash & Welcome ---
import 'features/splash/splash_screen.dart';
import 'features/welcome/welcome1_screen.dart';
import 'features/welcome/welcome2_screen.dart';
import 'features/welcome/welcome3_screen.dart';

// --- Screens: Auth ---
import 'features/auth/login_screen.dart';
import 'features/admin/register_screen.dart';

// --- Screens: Doctor Features ---
import 'features/doctor/doctor_home_screen.dart';
import 'features/doctor/beds_screen.dart';
import 'features/doctor/patient_details_screen.dart';
import 'features/doctor/doctor_profile_screen.dart';
import 'features/doctor/update_doctor_profile_screen.dart';
import 'features/doctor/add_patient_screen.dart';

// --- Screens: Admin & Welcome Back ---
import 'features/admin/welcome_back_screen.dart';
import 'features/admin/super_admin_screen.dart';

void main() async {
WidgetsFlutterBinding.ensureInitialized();
runApp(const MedMonitorApp());
}

class MedMonitorApp extends StatefulWidget {
const MedMonitorApp({super.key});

@override
State<MedMonitorApp> createState() => _MedMonitorAppState();
}

class _MedMonitorAppState extends State<MedMonitorApp> {
// ✅ تم إضافة كل الحقول المطلوبة (Required) لتجنب الأخطاء في main وباقي الملفات
UserProfile doctorUser = UserProfile(
name: "Dr. Magdy Osama",
email: "doctor@medmonitor.com",
phone: "0123456789",
dob: "1980-01-01",
gender: "Male",
password: "password123",
specialization: "Cardiologist",
);

UserProfile nurseUser = UserProfile(
name: "Nurse Mary",
email: "nurse@medmonitor.com",
phone: "0123456788",
dob: "1990-05-15",
gender: "Female",
password: "password123",
specialization: "Critical Care",
);

UserProfile adminUser = UserProfile(
name: "Super Admin",
email: "admin@medmonitor.com",
phone: "0100000000",
dob: "1985-10-10",
gender: "Male",
password: "adminPassword",
specialization: "System Admin",
);

void updateDoctorInfo(UserProfile newUser) => setState(() => doctorUser = newUser);
void updateNurseInfo(UserProfile newUser) => setState(() => nurseUser = newUser);
void updateAdminInfo(UserProfile newUser) => setState(() => adminUser = newUser);

@override
Widget build(BuildContext context) {
return MultiProvider(
providers: [
ChangeNotifierProvider(create: (_) => AuthProvider()),
ChangeNotifierProvider(create: (_) => NotificationProvider()),
ChangeNotifierProvider(create: (_) => DoctorProvider()),
],
child: MaterialApp(
title: 'Med Monitor',
debugShowCheckedModeBanner: false,
theme: ThemeData(
useMaterial3: true,
primaryColor: const Color(0xFF719EFF),
scaffoldBackgroundColor: const Color(0xFFEDF3FF),
),
initialRoute: '/',
onGenerateRoute: (settings) {
switch (settings.name) {
case '/': return MaterialPageRoute(builder: (_) => const SplashScreen());
case '/welcome1': return MaterialPageRoute(builder: (_) => const Welcome1Screen());
case '/welcome2': return MaterialPageRoute(builder: (_) => const Welcome2Screen());
case '/welcome3': return MaterialPageRoute(builder: (_) => const Welcome3Screen());
case '/login': return MaterialPageRoute(builder: (_) => const LoginScreen());
case '/register': return MaterialPageRoute(builder: (_) => const RegisterRoute());
case '/welcome_back': return MaterialPageRoute(builder: (_) => const WelcomeBackScreen());

case '/doctor':
return MaterialPageRoute(builder: (_) => DoctorHomeScreen(user: doctorUser, onUpdate: updateDoctorInfo));

case '/beds':
return MaterialPageRoute(builder: (_) => const BedsScreen(), settings: settings);

case '/patientDetails':
// التأكد من أن argument هو UserModel الموحد
final patient = settings.arguments as UserModel;
return MaterialPageRoute(builder: (_) => PatientDetailScreen(patient: patient));

case '/super_admin':
return MaterialPageRoute(builder: (_) => SuperAdminScreen(user: adminUser, onUpdate: updateAdminInfo));

default:
return MaterialPageRoute(
builder: (_) => Scaffold(body: Center(child: Text('Route ${settings.name} not found'))),
);
}
},
),
);
}
}

class RegisterRoute extends StatelessWidget {
const RegisterRoute({super.key});
@override
Widget build(BuildContext context) => const RegisterScreen();
}