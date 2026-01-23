import 'package:flutter/material.dart';
import 'flight_detail_page.dart';
import 'login_page.dart';           // 引入登录页
import 'flight_detail_page.dart';   // 引入航班详情页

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
      // 启动时先进入登录页
      home: const LoginPage(),
    );
  }
}

// 主页：管理底部导航栏 + 顶部个人中心
class MainHomePage extends StatefulWidget {
  const MainHomePage({super.key});

  @override
  State<MainHomePage> createState() => _MainHomePageState();
}

class _MainHomePageState extends State<MainHomePage> {
  int _currentIndex = 0; 

  final List<Widget> _pages = [
    const LicenseTab(),     
    const VolantaStatsTab(),
    const RosterTab(),      
    const TrainingTab(),    
  ];

  // 显示个人信息弹窗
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
              _buildProfileItem(Icons.person, "当前用户", "Captain INTJ"),
              _buildProfileItem(Icons.badge, "执照状态", "有效 (CPL)"),
              const Divider(),
              _buildProfileItem(Icons.info_outline, "软件版本", "v0.4.0 Beta"),
              _buildProfileItem(Icons.code, "开发者", "Captain INTJ & Gemini"),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.amber[50], borderRadius: BorderRadius.circular(8)),
                child: const Text(
                  "免责声明：本软件仅用于模拟飞行娱乐，严禁用于真实航空运行参考。",
                  style: TextStyle(fontSize: 12, color: Colors.brown),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(), 
              child: const Text("关闭"),
            ),
            FilledButton.icon(
              onPressed: () {
                Navigator.of(context).pop();
                // 返回登录页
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
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey)),
              Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
            ],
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
        ],
      ),
    );
  }
}

// ==========================================
// 模块 1: 个人执照信息 (Wrap 响应式布局版)
// ==========================================
class LicenseTab extends StatelessWidget {
  const LicenseTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Center(
        child: Wrap(
          spacing: 20,
          runSpacing: 20,
          alignment: WrapAlignment.center,
          children: [
            // 第一页
            _buildLicenseCard(
              children: [
                _buildHeader(),
                const SizedBox(height: 20),
                _buildFieldBlock("V", "执照编号 / License No.", "51010121010001"),
                const SizedBox(height: 15),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 90, height: 120,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        border: Border.all(color: Colors.grey),
                      ),
                      child: const Icon(Icons.person, size: 60, color: Colors.grey),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildFieldBlock("II", "姓名 / Name", "何政洋\nHe Zhengyang"),
                          const SizedBox(height: 8),
                          _buildFieldBlock("III", "性别 / Sex", "男 / Male"),
                          const SizedBox(height: 8),
                          _buildFieldBlock("XIV", "国籍 / Nationality", "中国 / CHINA"),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                _buildFieldBlock("VI", "出生日期 / Date of Birth", "2002-05-29"),
                const SizedBox(height: 15),
                _buildFieldBlock("XII", "地址 / Address", "成都市武侯区太平寺机场\n西部空军飞行部"),
                const SizedBox(height: 5),
                _buildFieldBlock("", "邮政编码 / Zip Code", "510065"),
              ],
            ),

            // 第二页
            _buildLicenseCard(
              children: [
                _buildSectionTitle("有效期 / Validity"),
                const SizedBox(height: 10),
                _buildFieldBlock("IX", "有效期 / Period of Validity", 
                  "2021-09-30 至 2026-09-30\nFrom 30 Sept 2021 to 30 Sept 2026"),
                const SizedBox(height: 20),
                const Divider(),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildFieldBlock("X", "签发日期 / Issued", "2021-09-30"),
                    _buildFieldBlock("XI", "更新日期 / Reissued", "2021-09-30"),
                  ],
                ),
                const SizedBox(height: 20),
                _buildFieldBlock("VIII", "颁发条件 / Condition", "CCAR-61 部 / Part 61"),
              ],
            ),

            // 第三页
            _buildLicenseCard(
              children: [
                _buildSectionTitle("XII 等级 / Ratings"),
                const SizedBox(height: 15),
                _buildRatingBlock("航线运输驾驶员 (ATP)", "飞机 / 多发陆地", "A-320, A-350, A-330"),
                const Divider(height: 20),
                _buildRatingBlock("商用权利 (Commercial)", "飞机 / 多发陆地", "C-919 (仅限副驾驶)"),
                const Divider(height: 20),
                _buildRatingBlock("型别飞行教员 (Instructor)", "A-320(C)", ""),
                const SizedBox(height: 30),
                _buildSectionTitle("XIII 备注 / Remarks"),
                const SizedBox(height: 10),
                _buildRemarkItem("1", "英语语言能力5级 (至 2025-10-06)"),
                _buildRemarkItem("2", "汉语语言能力6级"),
                _buildRemarkItem("3", "无线电通讯资格 / Radio Authorized"),
              ],
            ),

            // 第四页
            _buildLicenseCard(
              children: [
                _buildSectionTitle("记录页 / Record Pages"),
                const SizedBox(height: 10),
                Table(
                  border: TableBorder.all(color: Colors.grey[300]!),
                  columnWidths: const {
                    0: FlexColumnWidth(1.2), 
                    1: FlexColumnWidth(1),   
                    2: FlexColumnWidth(1.5), 
                  },
                  children: [
                    _buildTableHeader(),
                    _buildTableRow("2024-09-30", "PC-CAT III", "A-320/A-350"),
                    _buildTableRow("2024-09-30", "PC-PIC", "A-320/A-330"),
                    _buildTableRow("2024-09-30", "PC-PIC", "A-350"),
                    _buildTableRow("2024-09-30", "PC-CP", "C-919"),
                    _buildTableRow("2021-09-30", "PIC", "A-320/A-330"),
                  ],
                )
              ],
            ),
          ],
        ),
      ),
    );
  }

  // --- UI 组件封装 ---
  Widget _buildLicenseCard({required List<Widget> children}) {
    return Container(
      width: 380,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 15, offset: const Offset(0, 5))
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: children),
      ),
    );
  }

  Widget _buildHeader() {
    return Center(
      child: Column(
        children: [
          const Icon(Icons.stars, size: 40, color: Color(0xFFC71585)),
          const SizedBox(height: 10),
          const Text("中华人民共和国", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 2)),
          const Text("People's Republic of China", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(border: Border.all(color: Colors.black, width: 2)),
            child: const Column(
              children: [
                Text("航线运输驾驶员执照", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                Text("Airline Transport Pilot License", style: TextStyle(fontSize: 8, fontWeight: FontWeight.bold)),
              ],
            )
          ),
        ],
      ),
    );
  }

  Widget _buildFieldBlock(String index, String title, String content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (index.isNotEmpty)
          Text("$index  $title", style: const TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold))
        else
          Text(title, style: const TextStyle(fontSize: 10, color: Colors.grey)),
        const SizedBox(height: 4),
        Text(content, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, height: 1.4)),
      ],
    );
  }

  Widget _buildRatingBlock(String title, String category, String models) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.blueAccent)),
        const SizedBox(height: 4),
        if (category.isNotEmpty) Text(category, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        if (models.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(models, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w900)),
        ]
      ],
    );
  }

  Widget _buildRemarkItem(String index, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("$index. ", style: const TextStyle(fontWeight: FontWeight.bold)),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }

  TableRow _buildTableRow(String date, String type, String model) {
    return TableRow(
      children: [
        Padding(padding: const EdgeInsets.all(8), child: Text(date, style: const TextStyle(fontSize: 12))),
        Padding(padding: const EdgeInsets.all(8), child: Text(type, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold))),
        Padding(padding: const EdgeInsets.all(8), child: Text(model, style: const TextStyle(fontSize: 12))),
      ],
    );
  }

  TableRow _buildTableHeader() {
    return const TableRow(
      decoration: BoxDecoration(color: Color(0xFFF5F5F5)),
      children: [
        Padding(padding: EdgeInsets.all(8), child: Text("日期", style: TextStyle(fontSize: 10, color: Colors.grey))),
        Padding(padding: EdgeInsets.all(8), child: Text("类型", style: TextStyle(fontSize: 10, color: Colors.grey))),
        Padding(padding: EdgeInsets.all(8), child: Text("机型", style: TextStyle(fontSize: 10, color: Colors.grey))),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Container(
      padding: const EdgeInsets.only(left: 8),
      decoration: const BoxDecoration(
        border: Border(left: BorderSide(color: Colors.blueAccent, width: 4))
      ),
      child: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
    );
  }
}

// ==========================================
// 模块 2: 飞行时长统计
// ==========================================
class VolantaStatsTab extends StatelessWidget {
  const VolantaStatsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text("数据来源: Volanta (模拟连接)", style: TextStyle(fontSize: 12, color: Colors.grey)),
        const SizedBox(height: 10),
        Row(
          children: [
            _buildStatCard("总时长", "1,240.5 h", Colors.blue),
            _buildStatCard("总航段", "482", Colors.orange),
          ],
        ),
        const SizedBox(height: 20),
        const Text("最近飞行", style: TextStyle(fontWeight: FontWeight.bold)),
        _buildFlightLog("ZBAA - ZSPD", "B738", "2h 15m", "2026-01-20"),
        _buildFlightLog("ZSPD - RJBB", "A320", "2h 40m", "2026-01-18"),
        _buildFlightLog("VHHH - WSSS", "B77W", "3h 50m", "2026-01-15"),
      ],
    );
  }

  Widget _buildStatCard(String title, String value, Color color) {
    return Expanded(
      child: Card(
        color: color,
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
              Text(title, style: const TextStyle(color: Colors.white70)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFlightLog(String route, String plane, String time, String date) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 4),
      color: Colors.white,
      child: ListTile(
        leading: const Icon(Icons.flight_takeoff, color: Colors.blueAccent),
        title: Text(route, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("$plane · $date"),
        trailing: Text(time),
      ),
    );
  }
}

// ==========================================
// 模块 3: 公司排班 (已修复括号问题)
// ==========================================
class RosterTab extends StatelessWidget {
  const RosterTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Card(
          color: Colors.white,
          elevation: 4,
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("下个任务", style: TextStyle(color: Colors.grey)),
                Text("将在 18 小时后开始", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        // 传递 context
        _buildRosterItem(context, "1月24日", "08:00", "ZBAA -> ZUUU", "CA4102", "B738"),
        _buildRosterItem(context, "1月24日", "13:00", "ZUUU -> ZBAA", "CA4103", "B738"),
        _buildRosterItem(context, "1月26日", "09:30", "ZBAA -> RJTT", "CA925", "B77W"),
      ],
    );
  }

  Widget _buildRosterItem(BuildContext context, String date, String time, String route, String callsign, String plane) {
    return Card(
      color: Colors.white,
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 4),
      clipBehavior: Clip.antiAlias, 
      child: InkWell(
        onTap: () {
          // 跳转到详情页
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => FlightDetailPage(
                flightNo: callsign, 
                route: route
              )
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Column(
                children: [
                  Text(date, style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text(time, style: const TextStyle(fontSize: 18, color: Colors.blueAccent)),
                ],
              ),
              const SizedBox(width: 20),
              Container(width: 1, height: 40, color: Colors.grey[300]),
              const SizedBox(width: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(route, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.orange[100], 
                          borderRadius: BorderRadius.circular(4)
                        ),
                        child: Text(callsign, style: TextStyle(fontSize: 12, color: Colors.orange[900])),
                      ),
                      const SizedBox(width: 8),
                      Text(plane, style: const TextStyle(color: Colors.grey)),
                    ],
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
} // <--- 这里就是刚才缺失的那个括号，现在补上了！

// ==========================================
// 模块 4: 复训监控 (现在是独立的类了)
// ==========================================
class TrainingTab extends StatelessWidget {
  const TrainingTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text("资质有效期监控", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        _buildProgressCard("熟练检查 (PC)", 0.8, "剩余 160 天", Colors.green),
        _buildProgressCard("仪表等级 (IPC)", 0.2, "剩余 20 天 (警告)", Colors.red),
        _buildProgressCard("90天起落 (3次)", 1.0, "当前有效", Colors.blue),
        const SizedBox(height: 20),
        const Card(
          color: Colors.amberAccent,
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Row(
              children: [
                Icon(Icons.warning, color: Colors.brown),
                SizedBox(width: 10),
                Expanded(child: Text("您的 IPC 等级即将过期，请在 2 月 15 日前完成模拟机复训！")),
              ],
            ),
          ),
        )
      ],
    );
  }

  Widget _buildProgressCard(String title, double progress, String status, Color color) {
    return Card(
      color: Colors.white,
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(status, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 10),
            LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.grey[200],
              color: color,
              minHeight: 10,
              borderRadius: BorderRadius.circular(5),
            )
          ],
        ),
      ),
    );
  }
  
}