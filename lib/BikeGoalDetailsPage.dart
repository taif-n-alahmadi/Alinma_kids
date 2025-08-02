import 'package:flutter/material.dart';

class BikeGoalDetailsPage extends StatefulWidget {
  const BikeGoalDetailsPage({super.key});

  @override
  State<BikeGoalDetailsPage> createState() => _BikeGoalDetailsPageState();
}

class _BikeGoalDetailsPageState extends State<BikeGoalDetailsPage> {
  int _selectedIndex = 2; // الادخار

  @override
  Widget build(BuildContext context) {
    double savedAmount = 170;
    double goalAmount = 300;
    double progress = savedAmount / goalAmount;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: const Color(0xFF3C3A64),
          title: const Text('الهدف الادخاري'),
          centerTitle: true,
          leading: const Icon(Icons.arrow_back_ios),
          actions: const [
            Padding(padding: EdgeInsets.all(8), child: Icon(Icons.notifications_none))
          ],
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const Icon(Icons.savings_outlined, size: 60, color: Colors.green),
                Text('$savedAmount ﷼', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                const Text('اقتربت من تحقيق هدفك، بقي القليل!'),
                const SizedBox(height: 20),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 160,
                      height: 160,
                      child: CircularProgressIndicator(
                        value: progress,
                        strokeWidth: 12,
                        backgroundColor: Colors.grey.shade300,
                        color: Colors.green,
                      ),
                    ),
                    Column(
                      children: [
                        Text('$savedAmount / $goalAmount ﷼', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        const Icon(Icons.directions_bike, size: 40),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 4)],
                  ),
                  child: Column(
                    children: [
                      const Text("تحويل المال من وإلى المحفظة", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildAmountBox("الحصالة الادخارية"),
                          const Icon(Icons.compare_arrows, size: 30),
                          _buildAmountBox("المحفظة"),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          ElevatedButton(onPressed: () {}, child: const Text("تحويل")),
                          OutlinedButton(onPressed: () {}, child: const Text("إلغاء")),
                        ],
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
  
      ),
    );
  }

  Widget _buildAmountBox(String label) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Container(
          width: 90,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const TextField(
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: "0.00",
              isDense: true,
              contentPadding: EdgeInsets.zero,
            ),
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
