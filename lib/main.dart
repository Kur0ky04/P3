import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'screens/login.dart';
import 'screens/dashboard.dart';
import 'services/auth_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // I-initialize ang Supabase gamit ang iyong credentials
  await Supabase.initialize(
    url: 'https://aoplzqbsjyiikuxrubbg.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImFvcGx6cWJzanlpaWt1eHJ1YmJnIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzE0OTcwMTAsImV4cCI6MjA4NzA3MzAxMH0.koWAN8_quhbl0ePpUpsOGxEYJF-nb7mVQnyyeavtRgk',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FloodPredict System',
      debugShowCheckedModeBanner: false,
      // Dito natin inilagay ang custom DRRM theme para pare-pareho ang hitsura ng app
      theme: ThemeData(
        primaryColor: Colors.blue.shade900,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue.shade900,
          secondary: Colors.amber.shade700, // Kulay alerto
        ),
        scaffoldBackgroundColor: Colors.blue.shade50,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.blue.shade900,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),
      ),
      home: const Splash(),
    );
  }
}

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    super.initState();
    checkLogin();
  }

  void checkLogin() async {
    // Ginawang 2 seconds para mabasa ng user ang "FloodPredict" logo
    await Future.delayed(const Duration(seconds: 2));

    bool logged = await AuthService.isLoggedIn();

    if (!mounted) return;

    if (logged) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const Dashboard()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const Login()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade900, // Dark background para sa splash
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Splash Screen Logo and Branding
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.1),
              ),
              child: const Icon(Icons.water_drop, size: 80, color: Colors.white),
            ),
            const SizedBox(height: 20),
            const Text(
              "FloodPredict",
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 2.0,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              "Barangay Triangulo Early Warning System",
              style: TextStyle(
                fontSize: 14,
                color: Colors.white70,
                letterSpacing: 1.0,
              ),
            ),
            const SizedBox(height: 50),
            const CircularProgressIndicator(color: Colors.white),
            const SizedBox(height: 20),
            const Text(
              "Initializing System Data...",
              style: TextStyle(color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }
}