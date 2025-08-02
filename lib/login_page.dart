import 'package:flutter/material.dart';
import 'parent_home_page.dart';
import 'child_home_page.dart';
import 'InvestmentStartPage.dart';
import 'InvestmentsPage.dart';
import "TasksPage.dart";
import "SavingGoalsPage.dart";

class LoginPage extends StatefulWidget {
  @override
    const LoginPage({super.key});
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  bool isChildSelected = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // الدائرة الرمادية الفاتحة
          Positioned(
            top: -150,
            left: -120,
            child: Container(
              width: 400,
              height: 400,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFFCFD2DC).withOpacity(0.4),
              ),
            ),
          ),
          // الدائرة الرمادية الداكنة
          Positioned(
            top: -180,
            right: -80,
            child: Container(
              width: 360,
              height: 360,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF9EA2B1).withOpacity(0.6),
              ),
            ),
          ),

          // المحتوى الرئيسي
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const SizedBox(height: 80),
                  Text(
                    'أهلا بك !',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF364A63),
                      fontFamily: 'Outfit',
                    ),
                    textAlign: TextAlign.right,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'سعيدين برؤيتك',
                    style: TextStyle(
                      fontSize: 16,
                      color: Color(0xFF6C8DAC),
                      fontFamily: 'Outfit',
                    ),
                    textAlign: TextAlign.right,
                  ),
                  const SizedBox(height: 30),
                  Center(
                    child: RichText(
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
                  ),
                  const SizedBox(height: 30),

                  // زر التبديل
                  Container(
                    height: 45,
                    decoration: BoxDecoration(
                      color: Color(0xFFEAEAEA),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Row(
                      children: [
                        // الابن
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                isChildSelected = true;
                              });
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: isChildSelected
                                    ? Color(0xFFD9D9D9)
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(25),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                'الابن',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Outfit',
                                ),
                              ),
                            ),
                          ),
                        ),
                        // الأب
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                isChildSelected = false;
                              });
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: !isChildSelected
                                    ? Color(0xFFD9D9D9)
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(25),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                'ولي الأمر',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Outfit',
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  // اسم المستخدم
                  TextField(
                    textAlign: TextAlign.right,
                    decoration: InputDecoration(
                      hintText: 'أدخل اسم المستخدم',
                      hintStyle: TextStyle(fontFamily: 'Outfit'),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // كلمة المرور
                  TextField(
                    textAlign: TextAlign.right,
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: 'أدخل كلمة المرور',
                      hintStyle: TextStyle(fontFamily: 'Outfit'),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),

                  // نسيت كلمة المرور
                  Text(
                    'هل نسيت كلمة المرور ؟',
                    style: TextStyle(
                      fontSize: 14,
                      fontFamily: 'Outfit',
                      color: Colors.black87,
                    ),
                    textAlign: TextAlign.right,
                  ),
                  
                  const SizedBox(height: 30),

                  // زر تسجيل الدخول
         SizedBox(
  width: double.infinity,
  child: ElevatedButton(
    onPressed: () {
      if (isChildSelected) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const ChildHomePage()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const ParentHomePage()),
        );
      }
    },
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFF002D56),
      padding: const EdgeInsets.symmetric(vertical: 14),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
    ),
    child: const Text(
      'تسجيل الدخول',
      style: TextStyle(
        fontSize: 18,
        fontFamily: 'Outfit',
        color: Colors.white,
      ),
    ),
  ),
),


                  const SizedBox(height: 20),
                  
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
