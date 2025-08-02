import 'package:flutter/material.dart';
import 'child_evaluation_page.dart'; // تأكد من استيراد الصفحة الجديدة

class RecommendationsPage extends StatelessWidget {
  const RecommendationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned(
            top: -150,
            left: -100,
            child: Container(
              width: 400,
              height: 400,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFFCFD2DC).withOpacity(0.4),
              ),
            ),
          ),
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
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Column(
                children: [
                  _buildCard(
                    context,
                    name: 'سارة',
                    age: 9,
                    balance: 70,
                    doneTasks: 5,
                    remainingTasks: 3,
                    avatar: 'assets/images/girl.png',
                    backgroundColor: Color(0xFF81B29A),
                    onTap: null,
                  ),
                  const SizedBox(height: 20),
                  _buildCard(
                    context,
                    name: 'مها',
                    age: 8,
                    balance: 100,
                    doneTasks: 4,
                    remainingTasks: 4,
                    avatar: 'assets/images/blonde_girl.png',
                    backgroundColor: Color(0xFFF4F1DE),
                    onTap: null,
                  ),
                  const SizedBox(height: 20),
                  _buildCard(
                    context,
                    name: 'فارس',
                    age: 7,
                    balance: 50,
                    doneTasks: 4,
                    remainingTasks: 4,
                    avatar: 'assets/images/boy.png',
                    backgroundColor: Color(0xFFE07A5F),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ChildEvaluationPage(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                  _buildCard(
                    context,
                    name: 'عدي',
                    age: 12,
                    balance: 150,
                    doneTasks: 8,
                    remainingTasks: 0,
                    avatar: 'assets/images/boy2.png',
                    backgroundColor: Color(0xFFF2CC8F),
                    onTap: null,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(
    BuildContext context, {
    required String name,
    required int age,
    required int balance,
    required int doneTasks,
    required int remainingTasks,
    required String avatar,
    required Color backgroundColor,
    void Function()? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 38,
              backgroundImage: AssetImage(avatar),
              backgroundColor: Colors.transparent,
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      fontSize: 28,
                      fontFamily: 'Playfair',
                      fontWeight: FontWeight.bold,
                      color: backgroundColor.computeLuminance() > 0.5 ? Colors.black : Colors.white,
                    ),
                  ),
                  Text(
                    'العمر : $age',
                    style: TextStyle(
                      fontSize: 14,
                      color: backgroundColor.computeLuminance() > 0.5 ? Colors.black54 : Colors.white70,
                      fontFamily: 'Outfit',
                    ),
                  ),
                  Text(
                    'عدد المهام المنجزة : $doneTasks',
                    style: TextStyle(
                      fontSize: 14,
                      color: backgroundColor.computeLuminance() > 0.5 ? Colors.black54 : Colors.white70,
                      fontFamily: 'Outfit',
                    ),
                  ),
                  Text(
                    'الرصيد : $balance ريال',
                    style: TextStyle(
                      fontSize: 14,
                      color: backgroundColor.computeLuminance() > 0.5 ? Colors.black54 : Colors.white70,
                      fontFamily: 'Outfit',
                    ),
                  ),
                  Text(
                    'عدد المهام المتبقية : $remainingTasks',
                    style: TextStyle(
                      fontSize: 14,
                      color: backgroundColor.computeLuminance() > 0.5 ? Colors.black54 : Colors.white70,
                      fontFamily: 'Outfit',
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
