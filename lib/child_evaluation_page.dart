import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'parent_home_page.dart';
import 'settings_page.dart';
import 'statistics_page.dart';
import 'children_cards.dart';

class ChildEvaluationPage extends StatefulWidget {
  const ChildEvaluationPage({super.key});

  @override
  State<ChildEvaluationPage> createState() => _ChildEvaluationPageState();
}

class _ChildEvaluationPageState extends State<ChildEvaluationPage> {
  int _selectedIndex = 2;

  String evaluationLabel = '';
  String explanation = '';
  List<String> recommendations = [];

  @override
  void initState() {
    super.initState();
    loadEvaluation();
  }

  Future<void> loadEvaluation() async {
    final prefs = await SharedPreferences.getInstance();
    final label = prefs.getString('evaluationLabel') ?? '';

    final explanations = {
      'saver': 'مدبّر',
      'spender': 'مسرف',
      'generous': 'كريم',
    };

    final detailedMessages = {
      'saver': 'أداء ممتاز! استمر في الادخار. 💡',
      'spender': 'يبدو أن طفلك يصرف كثيرًا، حاول توعيته أكثر. 🛍',
      'generous': 'طفلك كريم بالتبرع 👏 استثمر في تعليمه المالي.',
    };

    final recommendationLists = {
      'saver': [
        'استمر على نفس النهج وشجّعه بالمكافآت.',
        'اعطه هدفًا جديدًا للادخار.',
      ],
      'spender': [
        'جرب تحدي "أسبوع بلا مشتريات".',
        'قلل المصروف مؤقتًا وراقب السلوك.',
        'كافئه فقط عند الالتزام.',
      ],
      'generous': [
        'علّمه التوازن بين التبرع والادخار.',
        'خصص له جزءًا ثابتًا للتبرع الشهري.',
        'ناقش معه أهمية التخطيط قبل التبرع.',
      ],
    };

    setState(() {
      evaluationLabel = explanations[label] ?? 'لم يتم التقييم';
      explanation = detailedMessages[label] ?? '';
      recommendations = recommendationLists[label] ?? [];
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

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFF39365B),
        body: SafeArea(
          child: Column(
            children: [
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
                      // تقييم الطفل
                      Row(
                        children: [
                          const CircleAvatar(
                            backgroundImage: AssetImage('assets/images/boy.png'),
                            radius: 35,
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                const Text(
                                  "فارس",
                                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  "ابنك هذا الأسبوع : $evaluationLabel",
                                  style: const TextStyle(
                                    color: Colors.orange,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 6),
                                const Text(
                                  "مستوى الأداء:",
                                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  explanation,
                                  style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 28),

                      // التوصيات
                      const Text("التوصيات:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: recommendations.map((rec) => Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text("✅ ", style: TextStyle(fontSize: 18)),
                                Expanded(
                                  child: Text(
                                    rec,
                                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ],
                            ),
                          )).toList(),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // رسالة دعم
                      const Text("رسالة دعم:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
                      const SizedBox(height: 8),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          explanation.isNotEmpty ? explanation : "عادي نغلط يا فارس، الأهم نتعلم.",
                          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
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
