import 'package:flutter/material.dart';
import 'parent_home_page.dart';
import 'statistics_page.dart';
import 'children_cards.dart'; // مسار الملف
 // أضف هذه فقط إذا عندك صفحة المهام

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool notificationsEnabled = true;
  int _selectedIndex = 3; // لأن الإعدادات هي العنصر الأخير

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    if (index == 0) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const ParentHomePage()),
      );
    } else if (index == 1) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const ChildrenCardsPage()),
      );
    } else if (index == 2) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const StatisticsPage()),
      );
    }
    // ما ننتقل إذا كان index == 3 لأننا داخل الإعدادات
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFF9DA1B2),
        body: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.only(top: 60, right: 20, left: 20),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => const ParentHomePage()),
                      );
                    },
                    child: const Icon(Icons.arrow_back_ios, color: Colors.white),
                  ),
                  const Spacer(),
                  const Text(
                    'الإعدادات',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Outfit',
                    ),
                  ),
                  const Spacer(flex: 2),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // White Card
            Expanded(
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: ListView(
                  children: [
                    // المستخدم
                    Row(
                      children: const [
                        CircleAvatar(
                          radius: 24,
                          backgroundColor: Colors.grey,
                          child: Icon(Icons.person, color: Colors.white),
                        ),
                        SizedBox(width: 12),
                        Text(
                          'محمد',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                            fontFamily: 'Rubik',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'إعدادات الحساب',
                      style: TextStyle(
                        color: Color(0xFFADADAD),
                        fontSize: 14,
                        fontFamily: 'Rubik',
                      ),
                    ),
                    const SizedBox(height: 24),

                    settingRow(title: 'اللغة', subtitle: 'العربية', icon: Icons.arrow_back_ios),
                    const Divider(),
                    settingRow(title: 'تغيير كلمة المرور', icon: Icons.arrow_back_ios),
                    const Divider(),
                    settingRow(title: 'إضافة ولي أمر آخر', icon: Icons.add),
                    const Divider(),
                    settingRow(title: 'ربط الحساب البنكي', icon: Icons.arrow_back_ios),
                    const Divider(),

                    // الإشعارات
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'تفعيل الاشعارات',
                          style: TextStyle(
                            fontSize: 18,
                            fontFamily: 'Rubik',
                          ),
                        ),
                        Switch(
                          value: notificationsEnabled,
                          onChanged: (val) {
                            setState(() {
                              notificationsEnabled = val;
                            });
                          },
                          activeColor: const Color(0xFF81B29A),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),

        // ✅ Bottom Navigation Bar
        bottomNavigationBar: BottomNavigationBar(
          selectedItemColor: const Color(0xFF3D4160),
          unselectedItemColor: Colors.grey,
          currentIndex: _selectedIndex,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          onTap: _onItemTapped,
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

  Widget settingRow({required String title, String? subtitle, required IconData icon}) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontFamily: 'Rubik',
        ),
      ),
      subtitle: subtitle != null
          ? Text(
              subtitle,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFFADADAD),
              ),
            )
          : null,
      trailing: Icon(icon, size: 20),
      onTap: () {},
    );
  }
}
