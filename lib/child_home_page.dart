// ✅ ChildHomePage.dart بعد التعديل الكامل لزر الرجوع إلى صفحة تسجيل الدخول + إدارة التنقل

import 'package:flutter/material.dart';
import 'TasksPage.dart';
import 'SavingGoalsPage.dart';
import 'InvestmentsPage.dart';
import 'donations_page.dart';
import 'login_page.dart';

class ChildHomePage extends StatefulWidget {
  const ChildHomePage({super.key});

  @override
  State<ChildHomePage> createState() => _ChildHomePageState();
}

class _ChildHomePageState extends State<ChildHomePage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    HomeContent(),
    TasksPage(),
    SavingGoalsPage(),
    InvestmentsPage(),
    DonationsPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: _pages[_selectedIndex],
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          selectedItemColor: const Color(0xFF3D4160),
          unselectedItemColor: Colors.grey,
          currentIndex: _selectedIndex,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          onTap: _onItemTapped,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
            BottomNavigationBarItem(icon: Icon(Icons.schedule), label: ''),
            BottomNavigationBarItem(icon: Icon(Icons.savings), label: ''),
            BottomNavigationBarItem(icon: Icon(Icons.trending_up), label: ''),
            BottomNavigationBarItem(icon: Icon(Icons.volunteer_activism), label: ''),
          ],
        ),
      ),
    );
  }
}

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  static Widget _buildTaskCard({required String title, required int reward, required bool completed}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: completed ? Colors.green : Colors.redAccent,
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(children: [
                Checkbox(value: completed, onChanged: null),
                const Icon(Icons.delete, color: Colors.redAccent),
              ]),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    completed ? 'مهمة منجزة' : 'مهمة غير منجزة',
                    style: TextStyle(
                        fontSize: 12,
                        color: completed ? Colors.green : Colors.redAccent),
                  ),
                  const SizedBox(height: 4),
                  Text('مكافأة المهمة  $reward  ₺',
                      style: const TextStyle(fontSize: 12, color: Colors.green)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Header
        Container(
          padding: const EdgeInsets.only(top: 50, right: 20, left: 20),
          decoration: const BoxDecoration(
            color: Color(0xFF2E2F57),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(40),
              bottomRight: Radius.circular(40),
            ),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
        GestureDetector(
  onTap: () {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
    );
  },
  child: const Icon(Icons.logout, color: Colors.white),
),

                  const Icon(Icons.notifications, color: Colors.white),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.person, size: 32, color: Colors.white),
                  SizedBox(width: 8),
                  Text('أهلاً بك صديقنا..',
                      style: TextStyle(color: Colors.white, fontSize: 18)),
                ],
              ),
              const Text(
                'فارس السالمي',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),

        // Wallet
        Container(
          margin: const EdgeInsets.all(20),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFFFEBD3), Color(0xFFFBD0BD)],
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: const [
                  Text('المحفظة',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text('الرصيد', style: TextStyle(fontSize: 14)),
                  SizedBox(height: 4),
                  Text('400',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                ],
              ),
              const Icon(Icons.account_balance_wallet, size: 60),
            ],
          ),
        ),

        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Align(
            alignment: Alignment.centerRight,
            child: Text(
              'المهام اليومية',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ),

        const SizedBox(height: 12),

        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            children: [
              _buildTaskCard(title: 'ترتيب السرير', reward: 5, completed: true),
              _buildTaskCard(title: 'قراءة سورة من القران الكريم', reward: 10, completed: false),
              _buildTaskCard(title: 'كتابة 5 كلمات عربية', reward: 7, completed: false),
            ],
          ),
        )
      ],
    );
  }
}
