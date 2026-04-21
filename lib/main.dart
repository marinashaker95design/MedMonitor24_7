import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/auth_provider.dart';
import 'package:med_monitor/providers/notification_provider.dart';
import 'package:med_monitor/features/auth/login_screen.dart';
import 'features/welcome/welcome1_screen.dart';
import 'features/welcome/welcome2_screen.dart';
import 'features/welcome/welcome3_screen.dart';

// Splash
import 'features/splash/splash_screen.dart';

// Auth
import 'features/auth/login_screen.dart';
import 'features/auth/register_screen.dart';
import 'features/auth/forgot_password/forgot_password_email_screen.dart';
import 'features/auth/forgot_password/otp_verification_screen.dart';
import 'features/auth/forgot_password/reset_password_screen.dart';
import 'features/auth/forgot_password/update_password.dart';

// Roles
import 'features/doctor/doctor_home_screen.dart';
import 'features/doctor/beds_screen.dart';
import 'features/doctor/help_screen.dart';
import 'features/doctor/settings_screen.dart';
import 'features/doctor/add_patient_screen.dart';
import 'features/doctor/patient_status_screen.dart';
import 'features/doctor/create_tasks_screen.dart';
import 'features/doctor/add_task_screen.dart';
import 'features/doctor/update_doctor_profile_screen.dart';
import 'features/doctor/doctor_profile_screen.dart';
import 'features/nurse/nurse_home_screen.dart';
import 'features/admin/admin_home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MedMonitorApp());
}

class MedMonitorApp extends StatelessWidget {
  const MedMonitorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider(), ),
          ChangeNotifierProvider(create: (_) => NotificationProvider() ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Med Monitor',
        theme: ThemeData(
          useMaterial3: true,
          primarySwatch: Colors.blue,
        ),
        initialRoute: '/',
        routes: {
          // Splash
          '/': (context) => const SplashScreen(),
          '/welcome1': (context) => const Welcome1Screen(),
          '/welcome2': (context) => const Welcome2Screen(),
          '/welcome3': (context) => const Welcome3Screen(),

          // Auth
          '/login': (context) => const LoginScreen(),
          '/register': (context) => const RegisterScreen(),
          '/forgot-email': (context) => const ForgotPasswordEmailScreen(),
          '/otp': (context) => const OtpVerificationScreen(),
          '/reset-password': (context) => const ResetPasswordScreen(),
          '/update-password': (context) => const UpdatePasswordScreen(),

          // Roles
          '/doctor': (context) => const DoctorHomeScreen(),
          //'/beds': (context) => const BedsScreen(),
          '/addPatient': (context) => const AddPatientScreen(),
          '/patientStatus': (context) {
            final args = ModalRoute.of(context)?.settings.arguments;
            final String status = (args is String) ? args : 'stable';
            return PatientStatusScreen(status: status);
          },

          '/tasks': (context) => const CreateTasksScreen(),
          '/add_task': (context) => const AddTaskScreen(),
          '/updateDoctorProfile': (context) => const UpdateDoctorProfileScreen(),
          '/doctorProfile': (context) => const DoctorProfileScreen(),
          '/settings': (context) => const SettingsScreen(),
          '/help': (context) => const HelpScreen(),
          //'/nurse': (context) => const NurseHomeScreen(),
          //'/admin': (context) => const AdminHomeScreen(),

        },
      ),
    );
  }
}