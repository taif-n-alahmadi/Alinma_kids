import 'dart:async';
import 'package:flutter/material.dart';
import 'login_page.dart'; // تأكد أن الملف موجود

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // الانتقال إلى صفحة تسجيل الدخول بعد 10 ثواني
    Timer(const Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image(
              image: AssetImage('assets/images/alinma_kids_logo.png'),
              width: 200,
            ),
            SizedBox(height: 20),
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'Alinma ',
                    style: TextStyle(
                      color: Color(0xFF364A63),
                      fontSize: 36,
                      fontFamily: 'Patua One',
                    ),
                  ),
                  TextSpan(
                    text: 'Kid',
                    style: TextStyle(
                      color: Color(0xFF6C8DAC),
                      fontSize: 36,
                      fontFamily: 'Patua One',
                    ),
                  ),
                  TextSpan(
                    text: 's',
                    style: TextStyle(
                      color: Color(0xFFDC795F),
                      fontSize: 36,
                      fontFamily: 'Patua One',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
