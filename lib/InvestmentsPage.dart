import 'package:flutter/material.dart';
import 'InvestmentStartPage.dart';

class InvestmentsPage extends StatelessWidget {
  const InvestmentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFE5E5E5),
        appBar: AppBar(
          title: const Text('التوعية الاستثمارية'),
          backgroundColor: Colors.indigo,
          leading: const Icon(Icons.arrow_back),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'مرحبًا بالمستثمر الصغير! 🌟\n\nهل أنت مستعد تبدأ رحلتك الذكية في عالم المال؟ اجمع النجوم، جاوب على الأسئلة، واكسب جوائز داخل اللعبة. كل نجمة تقرّبك أكثر لتكون خبيرًا!',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 20),
              const Text(
                'رحلتي الاستثمارية:',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.green[100],
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          const Icon(Icons.terrain, size: 64, color: Colors.green),
                          const SizedBox(height: 10),
                          const Text('خريطة الغابة'),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => const InvestmentStartPage()),
                              );
                            },
                            child: const Text('ابدأ التحدي'),
                          )
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.blue[100],
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: const [
                          Icon(Icons.ac_unit, size: 64, color: Colors.blue),
                          SizedBox(height: 10),
                          Text('خريطة الجليد'),
                          Text('قريبًا...', style: TextStyle(color: Colors.grey)),
                        ],
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
        
      ),
    );
  }
}
