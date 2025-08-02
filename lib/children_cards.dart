import 'package:flutter/material.dart';
import 'settings_page.dart'; // مسار الملف
import 'Statistics_page.dart'; // مسار الملف
import 'parent_home_page.dart'; // مسار الملف
class ChildrenCardsPage extends StatelessWidget {
  const ChildrenCardsPage({super.key});

  Widget buildCard({
    required String childName,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 6)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.credit_card, color: Colors.amber, size: 36),
          const SizedBox(height: 20),
          const Text("WRR", style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
          Text(
            childName,
            style: const TextStyle(color: Colors.grey, fontSize: 16),
          ),
          const SizedBox(height: 20),
          Align(
            alignment: Alignment.bottomRight,
            child: Text(
              "VISA",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.blue.shade800,
              ),
            ),
          ),
        ],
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
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Icon(Icons.arrow_back, color: Colors.white),
                    Text(
                      "بطاقات الأبناء",
                      style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    Icon(Icons.notifications, color: Colors.white),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Cards
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: const BoxDecoration(
                    color: Color(0xFFF6F3EF),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight: Radius.circular(40),
                    ),
                  ),
                  child: ListView(
                    children: [
                      buildCard(childName: "fars", color: const Color(0xFF8EBDA0)), // أخضر
                      buildCard(childName: "sara", color: const Color(0xFFF6D6C9)), // وردي
                      buildCard(childName: "maha", color: const Color(0xFFE6A58D)), // برتقالي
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
  currentIndex: 1,
  showSelectedLabels: false,
  showUnselectedLabels: false,
  onTap: (index) {
    if (index == 3) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const SettingsPage()),
      );
    }
        if (index == 2) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const StatisticsPage()),
      );
    }
        if (index == 0) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const ParentHomePage ()),
      );
    }
    // إذا بغيت تضيف صفحات لباقي العناصر لاحقًا
  },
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
