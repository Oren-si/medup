// lib/main.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// SERVICES
import 'services/notification_service.dart';

// PROVIDERS
import 'providers/auth_provider.dart';
import 'providers/patient_provider.dart';
import 'providers/reminder_provider.dart';
import 'providers/content_provider.dart';
import 'providers/report_provider.dart';
import 'providers/chat_provider.dart';

// SHARED SCREENS
import 'screens/shared/splash_screen.dart';
import 'screens/auth/login_screen.dart';

// NUTRITION SCREENS
import 'screens/nutrition/nutrition_list_screen.dart';
import 'screens/nutrition/add_nutrition_screen.dart';
import 'screens/nutrition/edit_nutrition_screen.dart';

// ADMIN
import 'screens/admin/admin_home.dart';

// CLINICIAN
import 'screens/clinician/clinician_home.dart';

// PATIENT
import 'screens/patient/patient_home.dart';

// THEME
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // --------------------------------------------------------
  // INITIALIZE NOTIFICATION SERVICE
  // --------------------------------------------------------
  await NotificationService.init();   // ✅ ADDED HERE

  runApp(const MedUpArtApp());
}

class MedUpArtApp extends StatelessWidget {
  const MedUpArtApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // AUTH — includes default admin + login state
        ChangeNotifierProvider(
          create: (_) => AuthProvider()..seedDefaultAdmin(),
        ),

        // PATIENT DATA PROVIDER
        ChangeNotifierProvider(create: (_) => PatientProvider()),

        // REMINDERS
        ChangeNotifierProvider(create: (_) => ReminderProvider()),

        // EDUCATION CONTENT
        ChangeNotifierProvider(create: (_) => ContentProvider()),

        // REPORTS
        ChangeNotifierProvider(create: (_) => ReportProvider()),

        // CHAT — all global clinician messages + patient messages
        ChangeNotifierProvider(create: (_) => ChatProvider()),
      ],

      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'MedUp ART App',

        themeMode: ThemeMode.dark,
        darkTheme: AppTheme.dark,
        theme: AppTheme.dark,

        home: const SplashScreen(), // FIRST SCREEN

        routes: {
          // Auth
          LoginScreen.routeName: (_) => const LoginScreen(),

          // Admin
          AdminHome.routeName: (_) => const AdminHome(),

          // Clinician
          ClinicianHome.routeName: (_) => const ClinicianHome(),

          // Patient
          PatientHome.routeName: (_) => const PatientHome(),

          // Nutrition CRUD
          '/nutrition': (_) => const NutritionListScreen(),
          '/add-nutrition': (_) => const AddNutritionScreen(),
          '/edit-nutrition': (_) => const EditNutritionScreen(),
        },
      ),
    );
  }
}
