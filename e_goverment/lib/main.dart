import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'Pages/dashboard.dart';
import 'auth/ForgotPassword.dart';
import 'auth/Login.dart';
import 'auth/register.dart';



void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString('jwt_token');
  final role = prefs.getString('user_role');

  runApp(MyApp(initialRoute: token != null
      ? (role == 'ADMIN' ? '/admin' : '/customer')
      : '/login'));
  // bj
}

class MyApp extends StatelessWidget {
  final String initialRoute;
  const MyApp({required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'e-Government',
      initialRoute: initialRoute,
      routes: {
        '/login': (_) => LoginPage(),
        '/register': (_) => RegisterPage(),
        '/forgot': (_) => ForgotPasswordPage(),
        '/customer': (_) => CustomerDashboard(),
        '/admin': (_) => AdminDashboard(),
      },
    );
  }
}
