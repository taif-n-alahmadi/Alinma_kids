import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'parent_home_page.dart';
import 'settings_page.dart';
import 'children_cards.dart';
import 'child_evaluation_page.dart';

class StatisticsPage extends StatefulWidget {
  const StatisticsPage({super.key});

  @override
  State<StatisticsPage> createState() => _StatisticsPageState();
}

class _StatisticsPageState extends State<StatisticsPage> {
  int _selectedIndex = 2;

  String evaluationLabel = '';
  Color levelColor = Colors.grey;
  int starCount = 0;

  @override
  void initState() {
    super.initState();
    loadEvaluationLabel();
  }

  Future<void> loadEvaluationLabel() async {
    final prefs = await SharedPreferences.getInstance();
    final label = prefs.getString('evaluationLabel') ?? '';

    final labelsMap = {
      'saver': 'مدخر',
      'spender': 'مسرف',
      'generous': 'كريم',
    };

    final colorsMap = {
      'saver': Colors.green,
      'spender': Colors.red,
      'generous': Colors.orange,
    };

    final starsMap = {
      'saver': 5,
      'spender': 1,
      'generous': 4,
    };

    setState(() {
      evaluationLabel = labelsMap[label] ?? 'غير محدد';
      levelColor = colorsMap[label] ?? Colors.grey;
      starCount = starsMap[label] ?? 0;
    });
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    if (index == 0) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const ParentHomePage()));
    } else if (index == 1) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const ChildrenCardsPage()));
    } else if (index == 3) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const SettingsPage()));
    }
  }

  Widget buildStatsCard({
    required String name,
    required String imagePath,
    required String month,
    required String levelText,
    required Color levelColor,
    required int stars,
    required int saving,
    required int donation,
    required int spending,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // الاسم والصورة
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  backgroundImage: AssetImage(imagePath),
                  radius: 30,
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    Text("شهر $month م", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Text(levelText, style: TextStyle(color: levelColor, fontWeight: FontWeight.bold, fontSize: 15)),
                        const SizedBox(width: 6),
                        Row(
                          children: List.generate(5, (index) {
                            return Icon(
                              Icons.star,
                              size: 18,
                              color: index < stars ? Colors.amber : Colors.grey.shade300,
                            );
                          }),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),

            const Text(
              "إجمالي المتبقي من الرصيد: 50 ريال",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            // البيانات المالية
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black26),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("الادخار: $saving ريال", style: const TextStyle(fontWeight: FontWeight.bold)),
                      Text("التبرع: $donation ريال", style: const TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("الصرف: $spending ريال", style: const TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // الأزرار
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF3D4160),
                      foregroundColor: Colors.white,
                      textStyle: const TextStyle(fontWeight: FontWeight.bold),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text("مكافأة"),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      textStyle: const TextStyle(fontWeight: FontWeight.bold),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text("إرسال رسالة"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFF39365B),
        body: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  children: const [
                    Icon(Icons.arrow_back, color: Colors.white),
                    Spacer(),
                    Text("الإحصائيات", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                    Spacer(),
                    Icon(Icons.notifications, color: Colors.white),
                  ],
                ),
              ),

              // المحتوى
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(
                    color: Color(0xFFF6F3EF),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight: Radius.circular(40),
                    ),
                  ),
                  child: ListView(
                    children: [
                      buildStatsCard(
                        name: "فارس",
                        imagePath: 'assets/images/boy.png',
                        month: "يوليو 2025",
                        levelText: evaluationLabel,
                        levelColor: levelColor,
                        stars: starCount,
                        saving: 50,
                        donation: 10,
                        spending: 15,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const ChildEvaluationPage()),
                          );
                        },
                      ),
                      buildStatsCard(
                        name: "مها",
                        imagePath: 'assets/images/girl.png',
                        month: "يوليو 2025",
                        levelText: "مسرفة",
                        levelColor: Colors.red,
                        stars: 2,
                        saving: 50,
                        donation: 10,
                        spending: 15,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
          selectedItemColor: const Color(0xFF3D4160),
          unselectedItemColor: Colors.grey,
          currentIndex: _selectedIndex,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          onTap: _onItemTapped,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
            BottomNavigationBarItem(icon: Icon(Icons.task), label: ''),
            BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: ''),
            BottomNavigationBarItem(icon: Icon(Icons.settings), label: ''),
          ],
        ),
      ),
    );
  }
}
