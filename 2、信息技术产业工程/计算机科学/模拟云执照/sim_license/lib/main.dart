import 'package:flutter/material.dart';

// 引入你原有的页面和模型
import 'login_page.dart';
import 'policy_page.dart';
import 'user_data.dart';
import 'settings_page.dart';

// 引入刚刚拆分的四个模块
import 'license_tab.dart';
import 'volanta_stats_tab.dart';
import 'roster_tab.dart';
import 'training_tab.dart';

void main() {
  runApp(const SimPilotApp());
}

class SimPilotApp extends StatelessWidget {
  const SimPilotApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SimPilot Cloud License',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
      home: const LoginPage(),
    );
  }
}

class MainHomePage extends StatefulWidget {
  final UserProfile? userProfile; 
  final bool isFirstRun;

  const MainHomePage({
    super.key, 
    this.userProfile, 
    this.isFirstRun = false 
  });

  @override
  State<MainHomePage> createState() => _MainHomePageState();
}

class _MainHomePageState extends State<MainHomePage> {
  int _currentIndex = 0; 
  late UserProfile _currentUser; 

  @override
  void initState() {
    super.initState();
    
    _currentUser = widget.userProfile ?? UserProfile(
      name: "Captain INTJ",
      gender: "男",
      nationality: "中国 / CHINA",
      birthDate: "2002-05-29",
      airline: "SimPilot Test Air",
      companyAddress: "Virtual Base, Chengdu",
      zipCode: "610000",
      licenseType: "航线运输驾驶员 (ATP)",
      licenseNo: "51099999" // ✨ 增加这行防止你直接F5调试时报错
    );

    if (widget.isFirstRun) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _showWelcomeDialog();
      });
    }
  }

  List<Widget> get _pages => [
    LicenseTab(user: _currentUser), 
    const VolantaStatsTab(),
    const RosterTab(),      
    const TrainingTab(), 
    const PolicyPage(),             
  ];

  void _showWelcomeDialog() {
    showDialog(
      context: context,
      barrierDismissible: false, 
      builder: (context) {
        return AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.celebration, color: Colors.orange, size: 30),
              SizedBox(width: 10),
              Text("入职通知书"),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("亲爱的 ${_currentUser.name} 学员：", style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              const Text("祝贺你顺利从航校毕业！"),
              const SizedBox(height: 10),
              Text("根据你提交的签约信息，你已被 ${_currentUser.airline} 录用。"),
              const SizedBox(height: 10),
              const Text("局方已为你颁发【商用驾驶员执照 (CPL)】。"),
              const SizedBox(height: 10),
              const Text("你的当前职级：见习副驾驶 (Trainee)"),
              const Divider(),
              const Text("请前往【我的执照】页面查看详情，并开始你的飞行生涯！", style: TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
          actions: [
            FilledButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("接受任命 / Accept"),
            ),
          ],
        );
      },
    );
  }

  void _showProfileDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.account_circle, color: Colors.blueAccent),
              SizedBox(width: 10),
              Text("个人中心"),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min, 
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildProfileItem(Icons.person, "当前用户", _currentUser.name), 
              _buildProfileItem(Icons.work, "所属航司", _currentUser.airline), 
              _buildProfileItem(Icons.badge, "当前执照", _currentUser.licenseType),
              const Divider(),
              _buildProfileItem(Icons.info_outline, "软件版本", "v0.5.0 Beta"),
            ],
          ),
          actions: [
            TextButton.icon(
              onPressed: () {
                Navigator.of(context).pop(); 
                Navigator.push(
                  context, 
                  MaterialPageRoute(builder: (context) => const SettingsPage())
                );
              },
              icon: const Icon(Icons.settings, size: 16, color: Colors.grey),
              label: const Text("设置", style: TextStyle(color: Colors.grey)),
            ),
            FilledButton.icon(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => const LoginPage())
                );
              },
              icon: const Icon(Icons.logout, size: 16),
              label: const Text("退出登录"),
              style: FilledButton.styleFrom(backgroundColor: Colors.redAccent),
            ),
          ],
        );
      },
    );
  }

  Widget _buildProfileItem(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.grey),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey)),
                Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
              ],
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text('SimPilot 飞行员生涯'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: IconButton(
              icon: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.person, color: Colors.blueAccent),
              ),
              tooltip: "个人信息",
              onPressed: _showProfileDialog,
            ),
          )
        ],
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _currentIndex = index; 
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.badge), label: '我的执照'),
          BottomNavigationBarItem(icon: Icon(Icons.analytics), label: '飞行统计'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_month), label: '排班计划'),
          BottomNavigationBarItem(icon: Icon(Icons.warning_amber), label: '复训监控'),
          BottomNavigationBarItem(icon: Icon(Icons.local_library), label: '政策解读'), 
        ],
      ),
    );
  }
}