import 'package:flutter/material.dart';
import 'BikeGoalDetailsPage.dart';

class SavingGoalsPage extends StatefulWidget {
  const SavingGoalsPage({super.key});

  @override
  State<SavingGoalsPage> createState() => _SavingGoalsPageState();
}

class _SavingGoalsPageState extends State<SavingGoalsPage> {
  int _selectedIndex = 2; // لأن صفحة الادخار هي الثالثة

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: const Color(0xFF3C3A64),
          title: const Text('اختيار الهدف', style: TextStyle(fontSize: 20)),
          centerTitle: true,
          leading: const Icon(Icons.arrow_back_ios),
        ),
        body: Padding(
          padding: const EdgeInsets.all(12),
          child: GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            children: [
              _buildGoalCard(
                context,
                imageUrl: 'https://cdn-icons-png.flaticon.com/512/2511/2511986.png',
                name: 'دراجة هوائية',
                amount: '300',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const BikeGoalDetailsPage()),
                ),
              ),
              _buildGoalCard(context, imageUrl: 'https://cdn-icons-png.flaticon.com/512/747/747376.png', name: 'آيفون 14', amount: '4000'),
              _buildGoalCard(context, imageUrl: 'https://cdn-icons-png.flaticon.com/512/888/888879.png', name: 'لابتوب HP', amount: '3500'),
              _buildGoalCard(context, imageUrl: 'https://cdn-icons-png.flaticon.com/512/2292/2292676.png', name: 'سكوتر', amount: '200'),
              _buildGoalCard(context, imageUrl: 'https://cdn-icons-png.flaticon.com/512/3565/3565418.png', name: 'بلايستيشن', amount: '1500'),
              _buildGoalCard(context, imageUrl: 'https://cdn-icons-png.flaticon.com/512/2972/2972073.png', name: 'دمية أطفال', amount: '150'),
            ],
          ),
        ),
     
      ),
    );
  }

  Widget _buildGoalCard(BuildContext context,
      {required String imageUrl, required String name, required String amount, VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      child: Card(
        elevation: 3,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(imageUrl, width: 50, height: 50),
            const SizedBox(height: 8),
            Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text('$amount ﷼', style: const TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
