import 'package:flutter/material.dart';
import 'settings_page.dart'; // مسار الملف
import 'Statistics_page.dart'; // مسار الملف
import 'children_cards.dart'; // مسار الملف
import 'login_page.dart'; // تأكد من أن اسم الملف صحيح


class ParentHomePage extends StatefulWidget {
  const ParentHomePage({super.key});

  @override
  State<ParentHomePage> createState() => _ParentHomePageState();
}

class _ParentHomePageState extends State<ParentHomePage> {
  int selectedGender = 1;
  int selectedCategory = 1;

  void showNotificationPopup() {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
              decoration: const BoxDecoration(
                color: Color(0xFFE0F7FA),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
              ),
          
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Row(
                    children: [
                      Icon(Icons.notifications, color: Colors.black),
                      SizedBox(width: 8),
                      Text("الاشعارات", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                      Spacer(),
                      Icon(Icons.close),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.teal),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        const Icon(Icons.check, color: Colors.teal),
                        const SizedBox(width: 10),
                        const Expanded(child: Text("سارة أنجزت جميع المهام")),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                            showSuccessToast("تم دفع مبلغ المهمة بنجاح");
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.teal.shade100,
                          ),
                          child: const Text("ادفع", style: TextStyle(color: Colors.teal)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.red),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.all(12),
                    child: const Row(
                      children: [
                        Icon(Icons.close, color: Colors.red),
                        SizedBox(width: 10),
                        Expanded(child: Text("خالد لم ينجز جميع المهام")),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      showSuccessToast("تم إرسال التنبيه");
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF3D4160),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text("ارسال تنبيه", style: TextStyle(color: Colors.white)),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void showSuccessToast(String message) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: const Color(0xFFDFF0D8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              const Icon(Icons.check_circle, color: Colors.green),
              const SizedBox(width: 10),
              Expanded(
                child: Text(message, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ),
    );
    Future.delayed(const Duration(seconds: 2), () => Navigator.pop(context));
  }

  void showAddChildPopup() {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              children: [
                const Row(
                  children: [
                    Icon(Icons.arrow_back_ios, size: 20),
                    SizedBox(width: 8),
                    Text('إضافة ابن', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
                  ],
                ),
                const SizedBox(height: 20),
                TextField(
                  decoration: InputDecoration(
                    hintText: 'فارس',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  decoration: InputDecoration(
                    hintText: '1111111111',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.calendar_today),
                    hintText: '11|2|1447',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    genderButton("ذكر", 1),
                    genderButton("أنثى", 2),
                  ],
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      showSuccessToast('تم إضافة ابنك و إصدار بطاقة صرف خاصة به بنجاح');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFFD180),
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text("إضافة"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void showAddTaskPopup() {
    TextEditingController taskTitle = TextEditingController();
    TextEditingController rewardController = TextEditingController();
    TextEditingController noteController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Row(
                  children: [
                    Icon(Icons.arrow_back_ios, size: 20),
                    SizedBox(width: 8),
                    Text('إضافة مهمة', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
                  ],
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: taskTitle,
                  decoration: InputDecoration(
                    hintText: 'قراءة سورة من القران الكريم',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  items: ['فارس', 'سارة', 'عدي'].map((name) {
                    return DropdownMenuItem<String>(
                      value: name,
                      child: Text(name),
                    );
                  }).toList(),
                  onChanged: (_) {},
                  decoration: InputDecoration(
                    hintText: 'اختر الطفل',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerRight,
                  child: const Text('تصنيف المهمة'),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    buildCategoryButton('المنزل', 1),
                    buildCategoryButton('التعليم', 2),
                    buildCategoryButton('اخرى', 3),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: rewardController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: '10',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  readOnly: true,
                  decoration: InputDecoration(
                    hintText: 'تاريخ انتهاء المهمة اختياري',
                    prefixIcon: const Icon(Icons.calendar_today),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerRight,
                  child: const Text('ملاحظة'),
                ),
                const SizedBox(height: 6),
                TextField(
                  controller: noteController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      showSuccessToast('تم إضافة المهمة بنجاح');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF3D4160),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text("إضافة"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildCategoryButton(String label, int value) {
    bool isSelected = selectedCategory == value;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedCategory = value),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFFCCE1CC) : Colors.transparent,
            border: Border.all(
              color: isSelected ? const Color(0xFF4CAF50) : Colors.grey.shade400,
              width: 1.8,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.black : Colors.grey,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget genderButton(String label, int value) {
    bool isSelected = selectedGender == value;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedGender = value),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 12),
          margin: const EdgeInsets.symmetric(horizontal: 6),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFFCCE1CC) : Colors.transparent,
            border: Border.all(
              color: isSelected ? const Color(0xFF87B990) : Colors.grey.shade400,
              width: 2,
            ),
            borderRadius: BorderRadius.circular(12),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: Colors.green.withOpacity(0.2),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ]
                : [],
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: isSelected ? Colors.black : Colors.grey,
            ),
          ),
        ),
      ),
    );
  }

  Widget taskCard(String name, String task, int reward, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        border: Border(right: BorderSide(color: color, width: 5)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(Icons.check_circle_outline, color: color),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              "$name - $task - مكافأة المهمة ",
              style: const TextStyle(fontSize: 14),
            ),
          ),
          Text(
            "ريال $reward",
            style: TextStyle(fontWeight: FontWeight.bold, color: color),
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
        backgroundColor: const Color(0xFFF9F7F4),
        body: SafeArea(
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: Color(0xFF373560),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                   Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
    // زر تسجيل الخروج
    GestureDetector(
      onTap: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const LoginPage()),
        );
      },
      child: const Icon(Icons.logout, color: Colors.white),
    ),

    // الجرس
    GestureDetector(
      onTap: showNotificationPopup,
      child: const Icon(Icons.notifications_none, color: Colors.white),
    ),
  ],
),

                    const SizedBox(height: 20),
                    const Text('أهلا بك محمد !', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                    const Text('أنت تصنع وعي ابنك المالي.. خطوة بخطوة.', style: TextStyle(color: Colors.white70, fontSize: 14)),
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      height: 130,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: const LinearGradient(
                          begin: Alignment.topRight,
                          end: Alignment.bottomLeft,
                          colors: [Color(0xFFE9AE7E), Color(0xFFCCE1CC)],
                        ),
                      ),
                      child: Stack(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: const [
                              Text('المحفظة', style: TextStyle(color: Color(0xFF373560), fontSize: 26, fontWeight: FontWeight.bold)),
                              Text('الرصيد', style: TextStyle(color: Colors.white, fontSize: 14)),
                              Text('2000', style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold)),
                            ],
                          ),
                          Positioned(
                            bottom: 0,
                            left: 0,
                            child: Image.asset('assets/images/apple-pay.png', width: 45),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: showAddTaskPopup,
                        icon: const Icon(Icons.add, color: Colors.white),
                        label: const Text("إضافة مهمة", style: TextStyle(color: Colors.white)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF3D4160),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: showAddChildPopup,
                        icon: const Icon(Icons.emoji_emotions_outlined),
                        label: const Text("إضافة ابن"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFFE1A1),
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text('مهام اليوم:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    Text('إظهار الكل', style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    taskCard("فارس", "ترتيب السرير", 5, Colors.green),
                    taskCard("سارة", "قراءة سورة", 10, Colors.red),
                    taskCard("عدي", "كتابة كلمات", 7, Colors.blue),
                  ],
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
  selectedItemColor: const Color(0xFF3D4160),
  unselectedItemColor: Colors.grey,
  currentIndex: 0,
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
        if (index == 1) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const ChildrenCardsPage ()),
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
