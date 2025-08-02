import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class TasksPage extends StatefulWidget {
  const TasksPage({super.key});

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  int donationCount = 0;
  int depositCount = 0;
  int savingCount = 0;
  int totalCompletedTasks = 0;

  List<bool> taskCompleted = List<bool>.filled(10, false);

  @override
  void initState() {
    super.initState();
    _resetSharedPreferences();
  }

  Future<void> _resetSharedPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('donationCount');
    await prefs.remove('depositCount');
    await prefs.remove('savingCount');
    await prefs.remove('totalCompletedTasks');
    await prefs.remove('taskCompleted');

    setState(() {
      donationCount = 0;
      depositCount = 0;
      savingCount = 0;
      totalCompletedTasks = 0;
      taskCompleted = List<bool>.filled(10, false);
    });
  }

  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('donationCount', donationCount);
    await prefs.setInt('depositCount', depositCount);
    await prefs.setInt('savingCount', savingCount);
    await prefs.setInt('totalCompletedTasks', totalCompletedTasks);
    await prefs.setStringList(
      'taskCompleted',
      taskCompleted.map((e) => e.toString()).toList(),
    );
  }

  Future<void> _sendEvaluationToModel() async {
    final url = Uri.parse('http://10.0.2.2:5000/predict');

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'Saving': savingCount,
        'Donation': donationCount,
        'Deposit': depositCount,
        'TotalTasks': totalCompletedTasks,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final label = data['label'];
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('evaluationLabel', label);
    }
  }

  void _showConfirmationDialog(String message, VoidCallback onContinue) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF2E2F57),
        content: Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.white),
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              onContinue();
            },
            child: const Text(
              'متابعة',
              style: TextStyle(color: Colors.white),
            ),
          )
        ],
      ),
    );
  }

  void _showOptionsDialog(int index) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF2E2F57),
        title: const Text(
          'ماذا تود أن تفعل بالمبلغ؟',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white),
        ),
        content: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _optionButton('ادخار', index, () => savingCount++),
            _optionButton('إيداع', index, () => depositCount++),
            _optionButton('تبرع', index, () => donationCount++),
          ],
        ),
      ),
    );
  }

  Widget _optionButton(String label, int index, VoidCallback action) {
  String message;
  if (label == 'ادخار') {
    message = "تم ادخار المبلغ في الحصالة 🏦";
  } else if (label == 'إيداع') {
    message = "تم إيداع المبلغ في المحفظة 💰";
  } else if (label == 'تبرع') {
    message = "شكراً لتبرعك 💖";
  } else {
    message = "تم استلام المبلغ بنجاح ✅";
  }

  return ElevatedButton(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.white,
      foregroundColor: const Color(0xFF2E2F57),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    ),
    onPressed: () {
      setState(() {
        action();
        taskCompleted[index] = true;
        totalCompletedTasks++;
      });
      _saveData();
      Navigator.pop(context);
      _showConfirmationDialog(message, () {});
      if (totalCompletedTasks == 8) _sendEvaluationToModel();
    },
    child: Text(label),
  );
}

  Widget _buildTaskTile(String task, String status, Color bgColor, Color textColor, int index, {bool showButton = false}) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  status,
                  style: TextStyle(color: textColor, fontSize: 12),
                ),
              ),
              const SizedBox(width: 8),
              if (showButton && !taskCompleted[index])
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2E2F57),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    textStyle: const TextStyle(fontSize: 12),
                    minimumSize: const Size(0, 28),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    visualDensity: VisualDensity.compact,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: () => _showOptionsDialog(index),
                  child: const Text("تم استلام مبلغ المهمة "),
                ),
            ],
          ),
          Text(task, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildDay(String day, String date, {bool isSelected = false}) {
    return Container(
      width: 50,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        border: Border.all(color: isSelected ? Colors.orange : Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
        color: isSelected ? Colors.orange.shade50 : Colors.transparent,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(day, style: TextStyle(color: isSelected ? Colors.orange : Colors.grey)),
          Text(date, style: TextStyle(color: isSelected ? Colors.orange : Colors.grey)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> taskData = [
      {"name": "ترتيب الغرفة", "status": "منجزة", "color": Colors.green},
      {"name": "تنظيف الحذاء", "status": "غير منجزة", "color": Colors.red},
      {"name": "إطعام الحيوان", "status": "غير منجزة", "color": Colors.red},
      {"name": "مساعدة الأم", "status": "منجزة", "color": Colors.green},
      {"name": "قراءة قصة", "status": "منجزة", "color": Colors.green},
      {"name": "الوضوء والصلاة", "status": "منجزة", "color": Colors.green},
      {"name": "حل الواجبات", "status": "منجزة", "color": Colors.green},
      {"name": "ممارسة الرياضة", "status": "منجزة", "color": Colors.green},
      {"name": "تجهيز الحقيبة", "status": "منجزة", "color": Colors.green},
      {"name": "تنظيف المكتب", "status": "منجزة", "color": Colors.green},
    ];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor:  Colors.white,
          elevation: 0,
          title: const Text('سجل المهام الشهري'),
          centerTitle: true,
          leading: const Icon(Icons.arrow_back_ios),
          actions: const [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Icon(Icons.notifications),
            )
          ],
        ),
        body: SafeArea(
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Column(
                  children: [
                    const Text('04 Mar - 11 Mar', style: TextStyle(fontSize: 16, color: Colors.orange)),
                    const SizedBox(height: 8),
                  SizedBox(
  height: 60,
  child: SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: Row(
      children: [
        _buildDay("Mon", "04"),
        _buildDay("Tue", "05"),
        _buildDay("Wed", "07"),
        _buildDay("Thu", "08", isSelected: true),
        _buildDay("Fri", "09"),
        _buildDay("Sat", "10"),
        _buildDay("Sun", "11"),
      ],
    ),
  ),
),

                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF8F0),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.orange.shade100),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'إنجاز المهام اليومية\n8/10 أنجزت',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 10),
                      ClipRRect(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        child: LinearProgressIndicator(
                          value: 0.8,
                          minHeight: 8,
                          color: Colors.orange,
                          backgroundColor: Color(0xFFFFE5C2),
                        ),
                      ),
                      SizedBox(height: 6),
                      Text('أداء رائع! تابع التقدم 💪', style: TextStyle(fontSize: 12)),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: taskData.length,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemBuilder: (context, index) {
                    var task = taskData[index];
                    return _buildTaskTile(
                      task["name"],
                      task["status"],
                      task["color"].shade100,
                      task["color"],
                      index,
                      showButton: task["status"] == "منجزة",
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
