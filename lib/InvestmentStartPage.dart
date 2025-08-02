import 'package:flutter/material.dart';
import 'InvestmentStagePage.dart';

class InvestmentStartPage extends StatefulWidget {
  const InvestmentStartPage({super.key});

  @override
  State<InvestmentStartPage> createState() => _InvestmentStartPageState();
}

class _InvestmentStartPageState extends State<InvestmentStartPage> {
  int _selectedIndex = 3; // لأن هذه صفحة الاستثمار

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFDCF3E3),
        appBar: AppBar(
          title: const Text('رحلة الاستثمار'),
          backgroundColor: Colors.teal,
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            const Icon(Icons.emoji_nature, size: 100, color: Colors.green),
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'هيا نبدأ مغامرتنا!\nأجب على الأسئلة واجمع النجوم لتصبح مستثمر ذكي 💡💰',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const InvestmentStagePage(stageNumber: 1)),
                );
              },
              child: const Text('ابدأ المرحلة الأولى'),
            ),
          ],
        ),
  
      ),
    );
  }
}
