import 'package:flutter/material.dart';
import 'InvestmentResultPage.dart';

class InvestmentStagePage extends StatelessWidget {
  final int stageNumber;

  const InvestmentStagePage({super.key, required this.stageNumber});

  @override
  Widget build(BuildContext context) {
    String question = 'إذا كان عندك 10 ريالات، وش الأفضل تسوي فيها؟';
    List<String> answers = ['أشتري كل شيء', 'أوفر نصها', 'أطنّشها'];
    String correct = 'أوفر نصها';

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.lightGreen[100],
        appBar: AppBar(
          title: Text('المرحلة $stageNumber'),
          backgroundColor: Colors.teal,
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Icon(Icons.map, size: 80, color: Colors.teal),
              const SizedBox(height: 16),
              Text(
                question,
                style: const TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 20),
              ...answers.map((ans) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                      ),
                      onPressed: () {
                        bool isCorrect = ans == correct;
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                InvestmentResultPage(correct: isCorrect),
                          ),
                        );
                      },
                      child: Text(ans),
                    ),
                  )),
            ],
          ),
        ),
      ),
    );
  }
}
