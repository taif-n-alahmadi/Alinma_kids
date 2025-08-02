import 'package:flutter/material.dart';

class InvestmentResultPage extends StatelessWidget {
  final bool correct;

  const InvestmentResultPage({super.key, required this.correct});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: correct ? Colors.green[100] : Colors.orange[100],
        appBar: AppBar(
          title: const Text('النتيجة'),
          backgroundColor: correct ? Colors.green : Colors.orange,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                correct ? Icons.star : Icons.star_half,
                size: 80,
                color: correct ? Colors.yellow[700] : Colors.grey,
              ),
              const SizedBox(height: 20),
              Text(
                correct
                    ? 'ممتاز! إجابة صحيحة، أنت على الطريق الصحيح!'
                    : 'حاول مرة أخرى وتعلم من الخيارات!',
                style: const TextStyle(fontSize: 20),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('عودة للمرحلة'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
